/**
 * @file mm.c
 * @brief A 64-bit struct-based implicit free list memory allocator
 *
 * 15-213: Introduction to Computer Systems
 *
 *This is an explicit segragated list implementation of a memory
 *allocator It uses best fit to find block fits and implements a variety of
 *functionalities such as malloc, calloc, realloc, and free. To increase
 *utilization, a footerless implementation was added for allocated block as well
 *as mini blocks.
 *
 * The segregated lists are in powers of two and there are
 * 14 different buckets to optimize efficiency/throughput.
 * Additionally, while finding a fit, I use a best fit method to increase
 * optimization and a best enough sort of fit to not sacrifice too much
 throughput.
 * In essence, if I have looked through a certain number of indexes and
 * there is a best fit, I will not waste any more time trying to find the
 * most optimal one.

 *
 *************************************************************************
 *
 * ADVICE FOR STUDENTS.
 * - Step 0: Please read the writeup!
 * - Step 1: Write your heap checker.
 * - Step 2: Write contracts / debugging assert statements.
 * - Good luck, and have fun!
 *
 *************************************************************************
 *
 * @author Sanaa Kapur <sanaak@andrew.cmu.edu>
 */

#include <assert.h>
#include <inttypes.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

#include "memlib.h"
#include "mm.h"

/* Do not change the following! */

#ifdef DRIVER
/* create aliases for driver tests */
#define malloc mm_malloc
#define free mm_free
#define realloc mm_realloc
#define calloc mm_calloc
#define memset mem_memset
#define memcpy mem_memcpy
#endif /* def DRIVER */

/* You can change anything from here onward */

/*
 *****************************************************************************
 * If DEBUG is defined (such as when running mdriver-dbg), these macros      *
 * are enabled. You can use them to print debugging output and to check      *
 * contracts only in debug mode.                                             *
 *                                                                           *
 * Only debugging macros with names beginning "dbg_" are allowed.            *
 * You may not define any other macros having arguments.                     *
 *****************************************************************************
 */
#ifdef DEBUG
/* When DEBUG is defined, these form aliases to useful functions */
#define dbg_requires(expr) assert(expr)
#define dbg_assert(expr) assert(expr)
#define dbg_ensures(expr) assert(expr)
#define dbg_printf(...) ((void)printf(__VA_ARGS__))
#define dbg_printheap(...) print_heap(__VA_ARGS__)
#else
/* When DEBUG is not defined, these should emit no code whatsoever,
 * not even from evaluation of argument expressions.  However,
 * argument expressions should still be syntax-checked and should
 * count as uses of any variables involved.  This used to use a
 * straightforward hack involving sizeof(), but that can sometimes
 * provoke warnings about misuse of sizeof().  I _hope_ that this
 * newer, less straightforward hack will be more robust.
 * Hat tip to Stack Overflow poster chqrlie (see
 * https://stackoverflow.com/questions/72647780).
 */
#define dbg_discard_expr_(...) ((void)((0) && printf(__VA_ARGS__)))
#define dbg_requires(expr) dbg_discard_expr_("%d", !(expr))
#define dbg_assert(expr) dbg_discard_expr_("%d", !(expr))
#define dbg_ensures(expr) dbg_discard_expr_("%d", !(expr))
#define dbg_printf(...) dbg_discard_expr_(__VA_ARGS__)
#define dbg_printheap(...) ((void)((0) && print_heap(__VA_ARGS__)))
#endif

/* Basic constants */

typedef uint64_t word_t;

/** @brief Word and header size (bytes) */
static const size_t wsize = sizeof(word_t);

/** @brief Double word size (bytes) */
static const size_t dsize = 2 * wsize;

/** @brief Minimum block size (bytes) */
static const size_t mini_block_size = dsize;

/** @brief Minimum standard block size (bytes) */
static const size_t min_block_size = 2 * dsize;

/**
 * Heap extension bytes, must be divisible by dsize so payloads are aligned
 */
static const size_t chunksize = (1 << 12);

/**
 * gets alloc status from header/footer
 */
static const word_t alloc_mask = 0x1;
// tells if prev block is allocated
static const word_t prev_amask = 0x2;
// tells if prev block is a mini
static const word_t prev_minimask = 0x4;
/**
 * gets block size from header/footer
 */
static const word_t size_mask = ~(word_t)0xF;
struct block;
// singly linked for mini blocks
typedef struct {
    struct block *next_free;
} minifreechain_t;

typedef struct {
    struct block *next_free;
    struct block *prev_free;

} freechain_t;

/** @brief Represents the header and payload of one block in the heap */
typedef struct block {
    /** @brief Header contains size + allocation flag */
    word_t header;

    union {
        minifreechain_t mini_free_pointer;
        freechain_t free_pointers;
        char payload[0];
    };

} block_t;

/* Global variables */

/** @brief Pointer to first block in the heap */
static block_t *heap_start = NULL;
#define num_seg_lists 14
static block_t *free_list[num_seg_lists];
static block_t *mini_free_list = NULL;
/*
 *****************************************************************************
 * The functions below are short wrapper functions to perform                *
 * bit manipulation, pointer arithmetic, and other helper operations.        *
 *                                                                           *
 * We've given you the function header comments for the functions below      *
 * to help you understand how this baseline code works.                      *
 *                                                                           *
 * Note that these function header comments are short since the functions    *
 * they are describing are short as well; you will need to provide           *
 * adequate details for the functions that you write yourself!               *
 *****************************************************************************
 */

/*
 * ---------------------------------------------------------------------------
 *                        BEGIN SHORT HELPER FUNCTIONS
 * ---------------------------------------------------------------------------
 */

/**
 * @brief Returns the maximum of two integers.
 * @param[in] x
 * @param[in] y
 * @return `x` if `x > y`, and `y` otherwise.
 */
static size_t max(size_t x, size_t y) {
    return (x > y) ? x : y;
}

/**
 * @brief Rounds `size` up to next multiple of n
 * @param[in] size
 * @param[in] n
 * @return The size after rounding up
 */
static size_t round_up(size_t size, size_t n) {
    return n * ((size + (n - 1)) / n);
}

/**
 * @brief Packs the `size` and `alloc` of a block into a word suitable for
 *        use as a packed value.
 *
 * Packed values are used for both headers and footers.
 *
 * The allocation status is packed into the lowest bit of the word.
 *
 * @param[in] size The size of the block being represented
 * @param[in] alloc True if the block is allocated
 * @param[in] prevAlloc True if the prev block is allocated
 * @param[in] prevMini True if the prev block is a mini block
 * @return The packed value
 */
static word_t pack(size_t size, bool alloc, bool prevAlloc, bool prevMini) {
    word_t word = size;
    if (alloc) {
        word |= alloc_mask;
    }
    if (prevAlloc)
        word |= prev_amask;
    if (prevMini)
        word |= prev_minimask;
    return word;
}

/**
 * @brief Extracts the size represented in a packed word.
 *
 * This function simply clears the lowest 4 bits of the word, as the heap
 * is 16-byte aligned.
 *
 * @param[in] word
 * @return The size of the block represented by the word
 */
static size_t extract_size(word_t word) {
    return (word & size_mask);
}

/**
 * @brief Extracts the size of a block from its header.
 * @param[in] block
 * @return The size of the block
 */
static size_t get_size(block_t *block) {
    return extract_size(block->header);
}

/**
 * @brief Given a payload pointer, returns a pointer to the corresponding
 *        block.
 * @param[in] bp A pointer to a block's payload
 * @return The corresponding block
 */
static block_t *payload_to_header(void *bp) {
    return (block_t *)((char *)bp - offsetof(block_t, payload));
}

/**
 * @brief Given a block pointer, returns a pointer to the corresponding
 *        payload.
 * @param[in] block
 * @return A pointer to the block's payload
 * @pre The block must be a valid block, not a boundary tag.
 */
static void *header_to_payload(block_t *block) {
    dbg_requires(get_size(block) != 0);
    return (void *)(block->payload);
}

/**
 * @brief Given a block pointer, returns a pointer to the corresponding
 *        footer.
 * @param[in] block
 * @return A pointer to the block's footer
 * @pre The block must be a valid block, not a boundary tag.
 */
static word_t *header_to_footer(block_t *block) {
    dbg_requires(get_size(block) != 0 &&
                 "Called header_to_footer on the epilogue block");
    return (word_t *)((char *)block + get_size(block) - wsize);
}

/**
 * @brief Given a block footer, returns a pointer to the corresponding
 *        header.
 * @param[in] footer A pointer to the block's footer
 * @return A pointer to the start of the block
 * @pre The footer must be the footer of a valid block, not a boundary tag.
 */
static block_t *footer_to_header(word_t *footer) {
    size_t size = extract_size(*footer);
    dbg_assert(size != 0 && "Called footer_to_header on the prologue block");
    return (block_t *)((char *)footer + wsize - size);
}

/**
 * @brief Returns the allocation status of a given header value.
 *
 * This is based on the lowest bit of the header value.
 *
 * @param[in] word
 * @return The allocation status correpsonding to the word
 */
static bool extract_alloc(word_t word) {
    return (bool)(word & alloc_mask);
}
/**
 * @brief Returns the allocation status of a given header value.
 *
 * This is based on the lowest bit of the header value.
 *
 * @param[in] word
 * @return The allocation status correpsonding to the word
 */
static bool extractPrevAlloc(word_t word) {
    return (bool)(word & prev_amask);
}
/**
 * @brief Returns the allocation status of a given header value.
 *
 * This is based on the lowest bit of the header value.
 *
 * @param[in] word
 * @return The allocation status correpsonding to the word
 */
static bool extractPrevMini(word_t word) {
    return (bool)(word & prev_minimask);
}
/**
 * @brief Returns the allocation status of a block, based on its header.
 * @param[in] block
 * @return The allocation status of the block
 */
static bool get_alloc(block_t *block) {
    return extract_alloc(block->header);
}
/**
 * @brief Returns the payload size of a given block.
 *
 * The payload size is equal to the entire block size minus the sizes of the
 * block's header for allocated or mini.
 *
 * @param[in] block
 * @return The size of the block's payload
 */
static size_t get_payload_size(block_t *block) {
    size_t asize = get_size(block);
    if (asize == mini_block_size || get_alloc(block))
        return asize - wsize;
    return asize - dsize;
}

/**
 * @brief Writes an epilogue header at the given address.
 *
 * The epilogue header has size 0, and is marked as allocated.
 *
 * @param[out] block The location to write the epilogue header
 */
static void write_epilogue(block_t *block) {
    dbg_requires(block != NULL);
    dbg_requires((char *)block + wsize - 1 == (char *)mem_heap_hi());
    block->header = pack(0, true, true, false);
}
/**
 * @brief Finds the next consecutive block on the heap.
 *
 * This function accesses the next block in the "implicit list" of the heap
 * by adding the size of the block.
 *
 * @param[in] block A block in the heap
 * @return The next consecutive block on the heap
 * @pre The block is not the epilogue
 */
static block_t *find_next(block_t *block) {
    dbg_requires(block != NULL);
    dbg_requires(get_size(block) != 0 &&
                 "Called find_next on the last block in the heap");
    return (block_t *)((char *)block + get_size(block));
}

/**
 * @brief Writes a block starting at the given address.
 *
 * This function writes both a header and footer, where the location of the
 * footer is computed in relation to the header.
 *
 * @param[out] block The location to begin writing the block header
 * @param[in] size The size of the new block
 * @param[in] alloc The allocation status of the new block
 * @param[in] prevAlloc The allocation status of the previous block
 * @param[in] prevMini if the previous block is a mini
 */
static void write_block(block_t *block, size_t size, bool alloc, bool prevAlloc,
                        bool prevMini) {
    dbg_requires(block != NULL);
    dbg_requires(size > 0);
    block->header = pack(size, alloc, prevAlloc, prevMini);
    if (!alloc &&
        size > mini_block_size) { // only free stdrd blocks have footers
        word_t *bfootp = header_to_footer(block);
        *bfootp = block->header;
    }
    block_t *nextBlock = find_next(block);
    word_t nextHead = nextBlock->header;
    bool nextHeadAlloc = extract_alloc(nextHead);
    size_t next_size = extract_size(nextHead);
    bool isMini = (size == mini_block_size);
    nextBlock->header = pack(next_size, nextHeadAlloc, alloc, isMini);
}

/**
 * @brief Finds the footer of the previous block on the heap.
 * @param[in] block A block in the heap
 * @return The location of the previous block's footer
 */
static word_t *find_prev_footer(block_t *block) {
    // Compute previous footer position as one word before the header
    return &(block->header) - 1;
}

/**
 * @brief Finds the previous consecutive block on the heap.
 *
 * This is the previous block in the "implicit list" of the heap.
 *
 * If the function is called on the first block in the heap, NULL will be
 * returned, since the first block in the heap has no previous block!
 *
 * The position of the previous block is found by reading the previous
 * block's footer to determine its size, then calculating the start of the
 * previous block based on its size.
 *
 * @param[in] block A block in the heap
 * @return The previous consecutive block in the heap.
 */
static block_t *find_prev(block_t *block) {
    dbg_requires(block != NULL);
    if (block == (block_t *)((char *)mem_heap_lo() + wsize))
        return NULL;
    if (!(extractPrevAlloc(block->header))) {
        if (extractPrevMini(block->header))
            return (block_t *)((char *)block - mini_block_size);
        else {
            word_t *prevFooter = find_prev_footer(block);
            return footer_to_header(prevFooter);
        }
    }
    return NULL;
}
/*
 * ---------------------------------------------------------------------------
 *                        END SHORT HELPER FUNCTIONS
 * ---------------------------------------------------------------------------
 */
/******** The remaining content below are helper and debug routines ********/
/*
 * ---------------------------------------------------------------------------
 *                        MY HELPER FUNCTIONS
 * ---------------------------------------------------------------------------
 */
/**
 * @brief gets segregated list index for block
 * *
 * @param[in] blockSize block size
 * @return index of correct seglist "bucket"
 */
static int getSegListi(size_t blockSize) {
    // because powers of two are an efficient scaling factor
    if (blockSize <= min_block_size)
        return 0;
    if (blockSize <= 2 * min_block_size)
        return 1;
    if (blockSize <= 4 * min_block_size)
        return 2;
    if (blockSize <= 8 * min_block_size)
        return 3;
    if (blockSize <= 16 * min_block_size)
        return 4;
    if (blockSize <= 32 * min_block_size)
        return 5;
    if (blockSize <= 64 * min_block_size)
        return 6;
    if (blockSize <= 128 * min_block_size)
        return 7;
    if (blockSize <= 256 * min_block_size)
        return 8;
    if (blockSize <= 512 * min_block_size)
        return 9;
    if (blockSize <= 1024 * min_block_size)
        return 10;
    if (blockSize <= 2048 * min_block_size)
        return 11;
    if (blockSize <= 4096 * min_block_size)
        return 12;
    return 13;
}
/**
 * @brief add free block to corresponding segregated list
 * @param block is the block that has been freed
 */
static void add_to_free_list(block_t *block) {
    dbg_requires(!get_alloc(block));
    dbg_requires(block != NULL);

    if (get_size(block) == mini_block_size) {
        block->mini_free_pointer.next_free = mini_free_list;
        mini_free_list = block; // singly linked mini free list stuff
    } else {
        int i = getSegListi(get_size(block)); // lookup
        block_t *head = free_list[i];
        block->free_pointers.next_free = head;
        block->free_pointers.prev_free = NULL;
        if (head != NULL)
            head->free_pointers.prev_free = block;
        free_list[i] = block;
    }
}
/**
 * @brief remove free block from corresponding segregated list,
 * @param block that has just been allocated
 * *
 */
static void remove_from_free_list(block_t *block) {
    dbg_requires(block != NULL);
    dbg_requires(!get_alloc(block));
    size_t blockSize = get_size(block);
    if (blockSize == mini_block_size) {
        block_t *current = mini_free_list;
        block_t *prev = NULL;
        while (current != NULL && current != block) {
            prev = current;
            current = current->mini_free_pointer.next_free;
        }
        if (prev == NULL)
            mini_free_list = block->mini_free_pointer.next_free;
        else
            prev->mini_free_pointer.next_free =
                block->mini_free_pointer.next_free;
        block->mini_free_pointer.next_free = NULL;
    } else {
        int index = getSegListi(blockSize);
        if (block->free_pointers.prev_free == NULL)
            free_list[index] = block->free_pointers.next_free;
        else
            block->free_pointers.prev_free->free_pointers.next_free =
                block->free_pointers.next_free;
        if (block->free_pointers.next_free != NULL)
            block->free_pointers.next_free->free_pointers.prev_free =
                block->free_pointers.prev_free;
        block->free_pointers.next_free = NULL;
        block->free_pointers.prev_free = NULL;
    }
}
/*
 * ---------------------------------------------------------------------------
 *                        END MY HELPER FUNCTIONS
 * ---------------------------------------------------------------------------
 */
/**
 * @brief
 *
 * checks freeness status of blocks surrounding a given block to see if larger
 * chunks can be coalesced
 *
 * @param[in] block free block to coalesce
 * @return pointer to header of coalesced block
 *
 */
static block_t *coalesce_block(block_t *block) {
    size_t blockSize = get_size(block);
    bool prevAlloc = extractPrevAlloc(block->header);
    bool prevMini = extractPrevMini(block->header);
    block_t *nextBlock = find_next(block);
    bool nextAlloc = get_alloc(nextBlock);
    bool writePrevAlloc = extractPrevAlloc(block->header);
    bool writePrevMini = extractPrevMini(block->header);
    if (prevAlloc && nextAlloc) { // both alloc
        write_block(block, blockSize, false, writePrevAlloc, writePrevMini);
        return block;
    } else if (prevAlloc && !nextAlloc) { // prev alloc next free
        remove_from_free_list(nextBlock);
        blockSize += get_size(nextBlock);
        write_block(block, blockSize, false, writePrevAlloc, writePrevMini);
        return block;
    } else if (!prevAlloc && nextAlloc) { // prev free, next alloc
        block_t *prevBlock;
        if (prevMini) {
            prevBlock = (block_t *)((char *)block - mini_block_size);
        } else {
            prevBlock = find_prev(block);
        }
        remove_from_free_list(prevBlock);
        blockSize += get_size(prevBlock);
        writePrevAlloc = extractPrevAlloc(prevBlock->header);
        writePrevMini = extractPrevMini(prevBlock->header);
        write_block(prevBlock, blockSize, false, writePrevAlloc, writePrevMini);
        return prevBlock;
    } else { // both free
        block_t *prevBlock;
        if (prevMini) {
            prevBlock = (block_t *)((char *)block - mini_block_size);
        } else {
            prevBlock = find_prev(block);
        }
        remove_from_free_list(prevBlock);
        remove_from_free_list(nextBlock);
        blockSize += get_size(prevBlock) + get_size(nextBlock);
        writePrevAlloc = extractPrevAlloc(prevBlock->header);
        writePrevMini = extractPrevMini(prevBlock->header);
        write_block(prevBlock, blockSize, false, writePrevAlloc, writePrevMini);
        return prevBlock;
    }
}

/**
 * @brief
 * requests more memory when heap extension is required
 *
 * @param[in] size amount of memory to extend the heap by
 * @return pointer to header of extended block
 */
static block_t *extend_heap(size_t size) {
    void *bp;
    // Allocate an even number of words to maintain alignment
    size = round_up(size, dsize);
    if ((bp = mem_sbrk((intptr_t)size)) == (void *)-1) {
        return NULL;
    }
    // Initialize free block header/footer
    block_t *block = payload_to_header(bp);
    bool newpalloc = extractPrevAlloc(block->header);
    bool nminialloc = extractPrevMini(block->header);
    write_block(block, size, false, newpalloc, nminialloc);
    // Create new epilogue header
    block_t *block_next = find_next(block);
    write_epilogue(block_next);
    // Coalesce in case the previous block was free
    block = coalesce_block(block);
    add_to_free_list(block);
    return block;
}

/**
 * @brief
 *splits a block if the allocated amount is too small
 *
 * @param[in] block is the size of the total space
 * @param[in] asize size that has been allocated
 */
static void split_block(block_t *block, size_t asize) {
    dbg_requires(get_alloc(block));
    size_t block_size = get_size(block);
    size_t remainder_size = block_size - asize; // allocated vs total block size

    bool prevAlloc = extractPrevAlloc(block->header);
    bool prevMini = extractPrevMini(block->header);
    if (remainder_size >= mini_block_size) {
        // Check if remainder is at least mini_block_size
        block_t *block_next;
        write_block(block, asize, true, prevAlloc, prevMini);
        bool writeCheeck = (asize == mini_block_size);
        block_next = find_next(block);
        write_block(block_next, remainder_size, false, true, writeCheeck);
        add_to_free_list(block_next);
    } else {
        write_block(block, block_size, true, prevAlloc, prevMini);
    }
    dbg_ensures(get_alloc(block));
}

/**
 * @brief
 *
 *uses best fit to find a place in the segregated list to put the new block
 * @param[in] asize size of the block to find
 * @return pointer to the header of the block
 */
static block_t *find_fit(size_t asize) {
    block_t *block;
    block_t *best_fit = NULL;
    size_t min_diff = (size_t)-1;
    if (asize == mini_block_size) {
        if (mini_free_list != NULL)
            return mini_free_list;
    }
    int index = getSegListi(asize);
    // Iterate through segregated lists from 'index' onwards
    for (int i = index; i < num_seg_lists; i++) {
        block = free_list[i];
        while (block != NULL) {
            if (get_size(block) >= asize) {
                size_t current_diff = get_size(block) - asize;
                if (current_diff == 0) {
                    return block; // Return this exact fit
                }
                if (current_diff < min_diff) { // does best fit
                    min_diff = current_diff;
                    best_fit = block;
                }
                // the concept behind this is to do a "best enough fit"
                // in the free block segmented list "Buckets". I was
                // having trouble with throughput so this cuts out
                // some of the searching to find the best bucket and
                // settles for an approximation if needed.
                if (best_fit != NULL && i > index + 2) {
                    return best_fit;
                }
            }
            block = block->free_pointers.next_free;
        }
    }
    return best_fit;
}

/**
 * @brief
 * checks if all structures are acting according to their invariants
 *
 * @param[in] line at which the error occured
 * @return true if the checker runs as desired, false otherwise
 */
bool mm_checkheap(int line) {
    block_t *block;
    if (*((word_t *)mem_heap_lo()) != pack(0, true, true, false)) {
        dbg_printf("Prologue Problems");
        return false;
    }
    for (block = (block_t *)((char *)mem_heap_lo() + wsize);
         get_size(block) > 0; block = find_next(block)) {

        if ((uintptr_t)(block->payload) % dsize != 0) {
            dbg_printf("Block payload not aligned");
            return false;
        }
        if (get_size(block) < min_block_size) {
            dbg_printf("Block less than min block size");
            return false;
        }
        // Blocks within heap boundaries
        if (!((char *)block >= (char *)mem_heap_lo() + wsize &&
              (char *)block + get_size(block) <= (char *)mem_heap_hi() + 1)) {
            dbg_printf("Block not in heap \n");
            return false;
        }
    }
    for (int i = 0; i < num_seg_lists; i++) {
        block_t *current = free_list[i];
        block_t *prev_in_list = NULL;
        while (current != NULL) {
            if (get_alloc(current)) {
                dbg_printf("Block in free list allocated!\n");
                return false;
            }
            if (current->free_pointers.prev_free != prev_in_list) {
                dbg_printf(" Inconsistent prev_free pointer");
                return false;
            }

            if (current->free_pointers.next_free != NULL &&
                current->free_pointers.next_free->free_pointers.prev_free !=
                    current) {
                dbg_printf(
                    " next_free pointer w mismatched prev_free in next block");
                return false;
            }
            if (getSegListi(get_size(current)) != i) {
                dbg_printf("Block in wrong segment 'bucket'");
                return false;
            }
            prev_in_list = current;
            current = current->free_pointers.next_free;
        }
    }
    block_t *miniPos = mini_free_list;
    while (miniPos != NULL) {
        if (get_size(miniPos) != mini_block_size) {
            dbg_printf("worong size for the mini");
            return false;
        }
        if (get_alloc(miniPos)) {
            dbg_printf("A mini is marked allocated :(");
            return false;
        }
        miniPos = miniPos->mini_free_pointer.next_free;
    }
    return true;
}

/**
 * @brief
 *
 *initializes the heap
 *
 * @return true if initialization happens, false otherwise
 */
bool mm_init(void) {
    mini_free_list = NULL;
    // Create the initial empty heap
    for (int i = 0; i < num_seg_lists; i++) {
        free_list[i] = NULL;
    }
    word_t *start = (word_t *)(mem_sbrk(2 * wsize));
    if (start == (void *)-1) {
        return false;
    }
    start[0] = pack(0, true, true, false); // Heap prologue (block footer)
    start[1] = pack(0, true, true, false); // Heap epilogue (block header)
    // Heap starts with first "block header", currently the epilogue
    heap_start = (block_t *)&(start[1]);
    // Extend the empty heap with a free block of chunksize bytes
    if (extend_heap(chunksize) == NULL) {
        return false;
    }
    return true;
}

/**
 * @brief
 *
 * allocates memory that has a payload of size bytes
 *
 * @param[in] size of payload to allocate
 * @return pointer to allocated block
 */
void *malloc(size_t size) {
    dbg_requires(mm_checkheap(__LINE__));

    size_t asize = 0;  // Adjusted block size
    size_t extendsize; // Amount to extend heap if no fit is found
    block_t *block;
    void *bp = NULL;

    // Initialize heap if it isn't initialized
    if (heap_start == NULL) {
        if (!(mm_init())) {
            return NULL;
        }
    }

    // Ignore spurious request
    if (size == 0) {
        dbg_ensures(mm_checkheap(__LINE__));
        return NULL;
    }

    // Adjust block size to include overhead and to meet alignment requirements
    if (size <= wsize) {
        asize = mini_block_size;
    } else {
        asize = round_up(size + wsize, dsize);
    }
    // Search the free list for a fit
    block = find_fit(asize);

    // If no fit is found, request more memory, and then and place the block
    if (block == NULL) {
        // Always request at least chunksize
        extendsize = max(asize, chunksize);
        block = extend_heap(extendsize);
        // extend_heap returns an error
        if (block == NULL) {
            return bp;
        }
    }
    // The block should be marked as free
    dbg_assert(!get_alloc(block));
    // Mark block as allocated
    size_t block_size = get_size(block);
    remove_from_free_list(block);
    write_block(block, block_size, true, extractPrevAlloc(block->header),
                extractPrevMini(block->header));

    // Try to split the block if too large
    split_block(block, asize);

    bp = header_to_payload(block);

    dbg_ensures(mm_checkheap(__LINE__));
    return bp;
}

/**
 * @brief
 *
 *  marks block as free and adds to segregated list if needed
 * @param[in] bp points to payload to be freed
 */
void free(void *bp) {
    dbg_requires(mm_checkheap(__LINE__));

    if (bp == NULL) {
        return;
    }

    block_t *block = payload_to_header(bp);
    // The block should be marked as allocated
    dbg_assert(get_alloc(block));

    // Try to coalesce the block with its neighbors
    block_t *new_block = coalesce_block(block);
    add_to_free_list(new_block);
    dbg_ensures(mm_checkheap(__LINE__));
}

/**
 * @brief
 *
 * gives an already allocated block a new size
 * @param[in] ptr points to payload that must be reallocated
 * @param[in] size size that we want to reallocate the block to
 * @return pointer to reallocated block
 */
void *realloc(void *ptr, size_t size) {
    block_t *block = payload_to_header(ptr);
    size_t copysize;
    void *newptr;

    // If size == 0, then free block and return NULL
    if (size == 0) {
        free(ptr);
        return NULL;
    }
    // If ptr is NULL, then equivalent to malloc
    if (ptr == NULL) {
        return malloc(size);
    }

    // Otherwise, proceed with reallocation
    newptr = malloc(size);

    // If malloc fails, the original block is left untouched
    if (newptr == NULL) {
        return NULL;
    }

    // Copy the old data
    copysize = get_payload_size(block); // gets size of old payload
    if (size < copysize) {
        copysize = size;
    }
    memcpy(newptr, ptr, copysize);

    // Free the old block
    free(ptr);

    return newptr;
}

/**
 * @brief
 *
 * allocates memory as specified by elemnts and size and initializes to zero
 * @param[in] elements number of elements in array
 * @param[in] size of each element
 * @return
 */
void *calloc(size_t elements, size_t size) {
    void *bp;
    size_t asize = elements * size;

    if (elements == 0 || size == 0) {
        return NULL;
    }
    if (asize / elements != size) {
        // Multiplication overflowed
        return NULL;
    }

    bp = malloc(asize);
    if (bp == NULL) {
        return NULL;
    }

    // Initialize all bits to 0
    memset(bp, 0, asize);

    return bp;
}

/*
 *****************************************************************************
 * Do not delete the following super-secret(tm) lines!                       *
 *                                                                           *
 * 53 6f 20 79 6f 75 27 72 65 20 74 72 79 69 6e 67 20 74 6f 20               *
 *                                                                           *
 * 66 69 67 75 72 65 20 6f 75 74 20 77 68 61 74 20 74 68 65 20               *
 * 68 65 78 61 64 65 63 69 6d 61 6c 20 64 69 67 69 74 73 20 64               *
 * 6f 2e 2e 2e 20 68 61 68 61 68 61 21 20 41 53 43 49 49 20 69               *
 *                                                                           *
 * 73 6e 27 74 20 74 68 65 20 72 69 67 68 74 20 65 6e 63 6f 64               *
 * 69 6e 67 21 20 4e 69 63 65 20 74 72 79 2c 20 74 68 6f 75 67               *
 * 68 21 20 2d 44 72 2e 20 45 76 69 6c 0a c5 7c fc 80 6e 57 0a               *
 *                                                                           *
 *****************************************************************************
 */

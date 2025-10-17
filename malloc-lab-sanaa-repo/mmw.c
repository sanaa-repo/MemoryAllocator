/**
 * @file mm.c
 * @brief A 64-bit struct-based implicit free list memory allocator
 *
 * 15-213: Introduction to Computer Systems
 *
 * This allocator implements a segregated explicit free list for larger blocks
 * and a dedicated singly-linked list for 16-byte "mini blocks". It uses
 * a header-only design for allocated blocks and a 'previous allocated' bit
 * in the current block's header to enable coalescing. A new 'previous is mini'
 * bit is added to support specific coalescing rules involving mini blocks.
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
 *
 * version with perfect score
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
 * *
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
static const size_t wsize = sizeof(word_t); // 8 bytes

/** @brief Double word size (bytes) */
static const size_t dsize = 2 * wsize; // 16 bytes, our mini block size

/** @brief Minimum block size for standard blocks (bytes) */
static const size_t min_block_size = 2 * dsize; // 32 bytes (header + footer + 2 pointers for free blocks)

/** @brief Size of a mini block (bytes) */
static const size_t mini_block_size = dsize; // 16 bytes (header + 8 byte payload/next_free pointer)

/**
 * Heap extension bytes, must be divisible by dsize so payloads are aligned
 */
static const size_t chunksize = (1 << 12); // 4KB

/**
 * gets alloc status from header/footer
 */
static const word_t alloc_mask = 0x1;

//Mask for the previous allocated status bit/immediately preceding physical block on the heap is allocated or free
static const word_t prev_alloc_mask = 0x2;

// Mask for the previous block being a mini block
static const word_t prev_is_mini_mask = 0x4; // Using the 3rd lowest bit

/**
 * gets block size from header/footer
 */
static const word_t size_mask = ~(word_t)0xF; // Clears the lowest 4 bits (for alloc, prev_alloc, prev_is_mini, and future flags)

struct block;
typedef struct {
    struct block *next_free;
    struct block *prev_free; // Doubly linked for standard segregated lists
} freechain_t;

// For mini blocks, we only need a singly linked list
typedef struct {
    struct block *next_free; // Singly linked for mini blocks
} mini_freechain_t;


/** @brief Represents the header and payload of one block in the heap */
typedef struct block {
    /** @brief Header contains size + allocation flag + previous allocation flag + previous is mini flag */
    word_t header;

    union {
        freechain_t free_pointers; // Used for standard free blocks
        mini_freechain_t mini_free_pointer; // Used for free mini blocks
        char payload[0]; // Used for allocated blocks and represents payload
    };

} block_t;

/* Global variables */

/** @brief Pointer to first block in the heap */
static block_t *heap_start = NULL;
#define num_seg_lists 14
static block_t *free_list[num_seg_lists]; // For standard blocks (>= min_block_size)
static block_t *mini_free_list_head = NULL; // Head of the singly-linked list for mini blocks (16 bytes)

/* Function prototypes for internal helper functions */
static size_t max(size_t x, size_t y);
static size_t round_up(size_t size, size_t n);
static word_t pack(size_t size, bool alloc, bool prev_alloc, bool prev_is_mini); // Updated signature
static size_t extract_size(word_t word);
static size_t get_size(block_t *block);
static block_t *payload_to_header(void *bp);
static void *header_to_payload(block_t *block);
static word_t *header_to_footer(block_t *block);
static block_t *footer_to_header(word_t *footer);
static size_t get_payload_size(block_t *block);
static bool extract_alloc(word_t word);
static bool get_alloc(block_t *block);
static bool extract_prev_alloc(word_t word);
static bool get_prev_alloc(block_t *block);
static bool extract_prev_is_mini(word_t word);
static bool get_prev_is_mini(block_t *block);
static void write_epilogue(block_t *block);
static void write_block(block_t *block, size_t size, bool alloc, bool prev_alloc_status, bool prev_is_mini_status);
static block_t *find_next(block_t *block);
static word_t *find_prev_footer(block_t *block); // Only for standard free blocks
static block_t *find_prev(block_t *block);

// My helper function prototypes
static int getSegListi(size_t blockSize);
static void add_to_free_list(block_t *block);
static void remove_from_free_list(block_t *block);
static block_t *coalesce_block(block_t *block);
static block_t *extend_heap(size_t size);
static void split_block(block_t *block, size_t asize);
static block_t *find_fit(size_t asize);

/*
 *****************************************************************************
 * The functions below are short wrapper functions to perform                *
 * bit manipulation, pointer arithmetic, and other helper operations.        *
 * *
 * We've given you the function header comments for the functions below      *
 * to help you understand how this baseline code works.                      *
 * *
 * Note that these function header comments are short since the functions    *
 * they are describing are short as well; you will need to provide           *
 * adequate details for the functions that you write yourself!               *
 *****************************************************************************
 */

/*
 * ---------------------------------------------------------------------------
 * BEGIN SHORT HELPER FUNCTIONS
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
 * @brief Packs the `size`, `alloc`, `prev_alloc`, and `prev_is_mini` of a block into a word suitable for
 * use as a packed value.
 *
 * Packed values are used for both headers and footers (for standard free blocks).
 *
 * The allocation status is packed into the lowest bit of the word.
 * The previous allocation status is packed into the second lowest bit.
 * The previous is mini status is packed into the third lowest bit.
 *
 * @param[in] size The size of the block being represented
 * @param[in] alloc True if the block is allocated
 * @param[in] prev_alloc True if the previous block is allocated
 * @param[in] prev_is_mini True if the previous block is a mini block
 * @return The packed value
 */
static word_t pack(size_t size, bool alloc, bool prev_alloc, bool prev_is_mini) {
    word_t word = size;
    if (alloc) {
        word |= alloc_mask;
    }
    if (prev_alloc) {
        word |= prev_alloc_mask;
    }
    if (prev_is_mini) {
        word |= prev_is_mini_mask;
    }
    return word;
}

/**
 * @brief Extracts the size represented in a packed word.
 *
 * This function simply clears the lowest 4 bits of the word, as the heap
 * is 16-byte aligned and the lowest 3 bits are used for status.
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
 * block.
 * @param[in] bp A pointer to a block's payload
 * @return The corresponding block
 */
static block_t *payload_to_header(void *bp) {
    return (block_t *)((char *)bp - offsetof(block_t, payload));
}

/**
 * @brief Given a block pointer, returns a pointer to the corresponding
 * payload.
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
 * footer. Only valid for standard free blocks.
 * @param[in] block
 * @return A pointer to the block's footer
 * @pre The block must be a valid standard free block, not a boundary tag.
 */
static word_t *header_to_footer(block_t *block) {
    dbg_requires(get_size(block) != 0 &&
                 "Called header_to_footer on the epilogue block");
    dbg_requires(!get_alloc(block) && "Called header_to_footer on an allocated block");
    dbg_requires(get_size(block) > mini_block_size && "Called header_to_footer on a mini block"); // Mini blocks don't have footers
    return (word_t *)((char *)block + get_size(block) - wsize);
}

/**
 * @brief Given a block footer, returns a pointer to the corresponding
 * header. Only valid for standard free blocks.
 * @param[in] footer A pointer to the block's footer
 * @return A pointer to the start of the block
 * @pre The footer must be the footer of a valid standard free block, not a boundary tag.
 */
static block_t *footer_to_header(word_t *footer) {
    size_t size = extract_size(*footer);
    dbg_assert(size != 0 && "Called footer_to_header on the prologue block");
    dbg_assert(size > mini_block_size && "Called footer_to_header on a mini block"); // Mini blocks don't have footers
    return (block_t *)((char *)footer + wsize - size);
}

/**
 * @brief Returns the payload size of a given block.
 *
 * The payload size is equal to the entire block size minus the size of the
 * block's header (and footer if it's a standard free block).
 * For mini blocks, it's just total size - header size.
 *
 * @param[in] block
 * @return The size of the block's payload
 */
static size_t get_payload_size(block_t *block) {
    size_t asize = get_size(block);
    // Payload size differs for allocated vs. free blocks
    // If allocated, only header overhead. If free, header + footer overhead.
    // Mini blocks (free or allocated) only have header overhead.
    if (get_alloc(block) || asize == mini_block_size) { // Allocated or mini block
        return asize - wsize;
    } else { // Standard free block
        return asize - dsize;
    }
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
 * @brief Returns the allocation status of a block, based on its header.
 * @param[in] block
 * @return The allocation status of the block
 */
static bool get_alloc(block_t *block) {
    return extract_alloc(block->header);
}

/**
 * @brief Returns the previous allocation status of a given header value.
 *
 * This is based on the second lowest bit of the word.
 *
 * @param[in] word
 * @return The previous allocation status corresponding to the word
 */
static bool extract_prev_alloc(word_t word) {
    return (bool)(word & prev_alloc_mask);
}

/**
 * @brief Returns the previous allocation status of a block, based on its header.
 * @param[in] block
 * @return The previous allocation status of the block
 */
static bool get_prev_alloc(block_t *block) {
    return extract_prev_alloc(block->header);
}

/**
 * @brief Returns whether the previous block was a mini block from a given header value.
 *
 * This is based on the third lowest bit of the word.
 *
 * @param[in] word
 * @return True if the previous block was a mini block
 */
static bool extract_prev_is_mini(word_t word) {
    return (bool)(word & prev_is_mini_mask);
}

/**
 * @brief Returns whether the previous block was a mini block, based on its header.
 * @param[in] block
 * @return True if the previous block was a mini block
 */
static bool get_prev_is_mini(block_t *block) {
    return extract_prev_is_mini(block->header);
}

/**
 * @brief Writes an epilogue header at the given address.
 *
 * The epilogue header has size 0, and is marked as allocated.
 * Its previous block's allocation status and mini-block status are determined
 * from the current last block in the heap.
 *
 * @param[out] block The location to write the epilogue header
 */
static void write_epilogue(block_t *block) {
    dbg_printf("  write_epilogue: Writing epilogue at %p\n", (void*)block);
    dbg_requires(block != NULL);
    dbg_requires((char *)block + wsize - 1 == (char *)mem_heap_hi());
    // For the initial epilogue, its previous is the prologue, which is allocated and not mini
    block->header = pack(0, true, true, false); // Initial epilogue assumes previous is prologue (allocated, not mini)
    dbg_printf("  write_epilogue: Epilogue header set to 0x%lx\n", block->header);
}

/**
 * @brief Writes a block starting at the given address.
 *
 * This function writes a header, and optionally a footer if the block is a
 * standard free block. It also updates the previous allocation bit and
 * previous-is-mini bit of the next block.
 *
 * @param[out] block The location to begin writing the block header
 * @param[in] size The size of the new block
 * @param[in] alloc The allocation status of the new block
 * @param[in] prev_alloc_status The prev_alloc status to pack into this block's header
 * @param[in] prev_is_mini_status The prev_is_mini status to pack into this block's header
 */
static void write_block(block_t *block, size_t size, bool alloc, bool prev_alloc_status, bool prev_is_mini_status) {
    dbg_printf("  write_block: Writing block at %p, size: %zu, alloc: %d, prev_alloc_status: %d, prev_is_mini_status: %d\n",
               (void*)block, size, alloc, prev_alloc_status, prev_is_mini_status);
    dbg_requires(block != NULL);
    dbg_requires(size > 0);

    block->header = pack(size, alloc, prev_alloc_status, prev_is_mini_status);
    dbg_printf("  write_block: Block %p header set to 0x%lx\n", (void*)block, block->header);
    if (!alloc && size > mini_block_size) { // Mini blocks don't have footers
        word_t *footerp = header_to_footer(block);
        *footerp = block->header; // Copy header to footer
        dbg_printf("  write_block: Block %p footer set to 0x%lx at %p\n", (void*)block, *footerp, (void*)footerp);
    }
    block_t *next_block = find_next(block);

    word_t next_header_current = next_block->header;
    size_t next_size = extract_size(next_header_current);
    bool next_alloc_status_current = extract_alloc(next_header_current);

    bool is_current_block_mini = (size == mini_block_size); // Check if the block being written IS a mini block
    next_block->header = pack(next_size, next_alloc_status_current, alloc, is_current_block_mini);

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
                 "Called find_next on the last block in the heap (epilogue)");
    return (block_t *)((char *)block + get_size(block));
}

/**
 * @brief Finds the footer of the previous block on the heap.
 * Only used for standard free blocks.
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
 * If the previous block is free (indicated by the `prev_alloc_mask` of the
 * current block's header), its footer is read to determine its size and location
 * for standard blocks, or its fixed mini_block_size if `prev_is_mini_mask` is set.
 * If the previous block is allocated, its footer is not available.
 *
 * @param[in] block A block in the heap.
 * @return The previous consecutive block in the heap if it's free,
 * or `NULL` if the previous block is allocated or if `block` is
 * the first block after the prologue.
 */
static block_t *find_prev(block_t *block) {
    dbg_printf("  find_prev: Called for block %p\n", (void*)block);
    dbg_requires(block != NULL);

    // If 'block' is the first user block, there's no previous user block.
    if (block == (block_t *)((char *)mem_heap_lo() + wsize)) {
        dbg_printf("  find_prev: Block %p is the first user block, returning NULL.\n", (void*)block);
        return NULL;
    }

    bool prev_alloc = get_prev_alloc(block);
    bool prev_is_mini = get_prev_is_mini(block);

    if (!prev_alloc) { // Previous block is free
        if (prev_is_mini) {
            dbg_printf("  find_prev: Previous block is free mini block. Size %zu.\n", mini_block_size);
            block_t *prev_block = (block_t *)((char *)block - mini_block_size);
            dbg_printf("  find_prev: Returning previous mini block %p.\n", (void*)prev_block);
            return prev_block;
        } else { // Previous block is a standard free block, so it has a footer
            word_t *footerp = find_prev_footer(block);
            dbg_printf("  find_prev: Previous block is standard free. Footer at %p, content 0x%lx\n", (void*)footerp, *footerp);
            block_t *prev_block = footer_to_header(footerp);
            dbg_printf("  find_prev: Returning previous standard block %p (size %zu)\n", (void*)prev_block, get_size(prev_block));
            return prev_block;
        }
    } else {
        dbg_printf("  find_prev: Previous block is allocated, returning NULL.\n");
        return NULL;
    }
}

/*
 * ---------------------------------------------------------------------------
 * END SHORT HELPER FUNCTIONS
 * ---------------------------------------------------------------------------
 */

/******** The remaining content below are helper and debug routines ********/
/*
 * ---------------------------------------------------------------------------
 * MY HELPER FUNCTIONS
 * ---------------------------------------------------------------------------
 */
/**
 * @brief gets segregated list index for standard blocks
 * *
 * @param[in] blockSize block size
 * @return index of correct seglist "bucket"
 */
static int getSegListi(size_t blockSize) {
    dbg_assert(blockSize != mini_block_size);

    if (blockSize <= min_block_size) return 0;
    if (blockSize <= 2 * min_block_size) return 1;
    if (blockSize <= 4 * min_block_size) return 2;
    if (blockSize <= 8 * min_block_size) return 3;
    if (blockSize <= 16 * min_block_size) return 4;
    if (blockSize <= 32 * min_block_size) return 5;
    if (blockSize <= 64 * min_block_size) return 6;
    if (blockSize <= 128 * min_block_size) return 7;
    if (blockSize <= 256 * min_block_size) return 8;
    if (blockSize <= 512 * min_block_size) return 9;
    if (blockSize <= 1024 * min_block_size) return 10;
    if (blockSize <= 2048 * min_block_size) return 11;
    if (blockSize <= 4096 * min_block_size) return 12;
    return 13;
}


/**
 * @brief add free block to corresponding segregated list or mini-block list
 * *
 */
static void add_to_free_list(block_t *block) {
    dbg_printf("  add_to_free_list: Adding block %p (size %zu, alloc %d) to free list.\n", (void*)block, get_size(block), get_alloc(block));
    dbg_requires(!get_alloc(block));
    dbg_requires(block != NULL);

    size_t blockSize = get_size(block);

    if (blockSize == mini_block_size) {
        // Add to mini_free_list_head (singly linked)
        block->mini_free_pointer.next_free = mini_free_list_head;
        mini_free_list_head = block;
        dbg_printf("  add_to_free_list: Added mini block %p to mini_free_list_head. Head now %p.\n", (void*)block, (void*)mini_free_list_head);
    } else {
        // Add to standard segregated list (doubly linked)
        int i = getSegListi(blockSize);
        dbg_printf("  add_to_free_list: Segregated list index: %d\n", i);
        block_t *head = free_list[i];
        block->free_pointers.next_free = head;
        block->free_pointers.prev_free = NULL;
        if (head != NULL) {
            head->free_pointers.prev_free = block;
            dbg_printf("  add_to_free_list: Head %p exists, setting its prev_free to %p.\n", (void*)head, (void*)block);
        }
        free_list[i] = block;
        dbg_printf("  add_to_free_list: free_list[%d] now points to %p.\n", i, (void*)block);
        dbg_printf("  add_to_free_list: Block %p: next_free %p, prev_free %p\n", (void*)block, (void*)block->free_pointers.next_free, (void*)block->free_pointers.prev_free);
    }
}

/**
 * @brief remove free block to corresponding segregated list or mini-block list,
 * takes care of neighboring pointers
 * *
 */
static void remove_from_free_list(block_t *block) {
    dbg_printf("  remove_from_free_list: Removing block %p (size %zu, alloc %d) from free list.\n", (void*)block, get_size(block), get_alloc(block));
    dbg_requires(block != NULL);
    dbg_requires(!get_alloc(block)); // Should be a free block

    size_t blockSize = get_size(block);

    if (blockSize == mini_block_size) {
        // Remove from mini_free_list_head (singly linked)
        block_t *current = mini_free_list_head;
        block_t *prev = NULL;
        while (current != NULL && current != block) {
            prev = current;
            current = current->mini_free_pointer.next_free;
        }

        dbg_assert(current == block); // Block must be in the mini-list if trying to remove

        if (prev == NULL) { // Block is the head
            mini_free_list_head = block->mini_free_pointer.next_free;
            dbg_printf("  remove_from_free_list: Mini block %p was head. New head %p.\n", (void*)block, (void*)mini_free_list_head);
        } else {
            prev->mini_free_pointer.next_free = block->mini_free_pointer.next_free;
            dbg_printf("  remove_from_free_list: Mini block %p removed. Prev (%p) now points to %p.\n", (void*)block, (void*)prev, (void*)block->mini_free_pointer.next_free);
        }
        block->mini_free_pointer.next_free = NULL;
    } else {
        // Remove from standard segregated list (doubly linked)
        int index = getSegListi(blockSize);
        dbg_printf("  remove_from_free_list: Segregated list index: %d.\n", index);
        dbg_printf("  remove_from_free_list: Block %p: next_free %p, prev_free %p\n", (void*)block, (void*)block->free_pointers.next_free, (void*)block->free_pointers.prev_free);

        if (block->free_pointers.prev_free == NULL) {
            dbg_printf("  remove_from_free_list: Block %p is head of list %d. Setting new head to %p.\n", (void*)block, index, (void*)block->free_pointers.next_free);
            free_list[index] = block->free_pointers.next_free;
        } else {
            dbg_printf("  remove_from_free_list: Block %p is not head. Updating prev_free's next_free.\n", (void*)block);
            block->free_pointers.prev_free->free_pointers.next_free = block->free_pointers.next_free;
        }

        if (block->free_pointers.next_free != NULL) {
            dbg_printf("  remove_from_free_list: Block %p has next_free %p. Updating next_free's prev_free.\n", (void*)block, (void*)block->free_pointers.next_free);
            block->free_pointers.next_free->free_pointers.prev_free = block->free_pointers.prev_free;
        }
        block->free_pointers.next_free = NULL;
        block->free_pointers.prev_free = NULL;
    }
    dbg_printf("  remove_from_free_list: Block %p removed. Pointers cleared.\n", (void*)block);
}


/*
 * ---------------------------------------------------------------------------
 * END MY HELPER FUNCTIONS
 * ---------------------------------------------------------------------------
 */
/**
 * @brief Coalesces free blocks with adjacent free blocks.
 *
 * Checks the allocation status of the previous and next blocks to see if
 * larger chunks can be formed by coalescing. It correctly handles the
 * footerless allocated blocks by checking the `prev_alloc_mask` and `prev_is_mini_mask`
 * for the previous block's status, and relies on the next block's header for its status.
 *
 * @param[in] block The newly freed block to coalesce.
 * @return A pointer to the header of the coalesced block.
 *
 */
static block_t *coalesce_block(block_t *block) {
    dbg_printf("coalesce_block: Coalescing block %p (size %zu, alloc %d)\n", (void*)block, get_size(block), get_alloc(block));
    size_t blockSize = get_size(block);
    bool prev_alloc = get_prev_alloc(block);
    bool prev_is_mini = get_prev_is_mini(block);
    block_t *nextBlock = find_next(block);
    // If nextBlock is the epilogue, it's considered allocated and we don't coalesce into it.
    bool next_alloc = get_alloc(nextBlock) || (get_size(nextBlock) == 0);
    bool next_is_mini = (get_size(nextBlock) == mini_block_size);
    dbg_printf("coalesce_block: prev_alloc: %d, prev_is_mini: %d, next_alloc: %d, next_is_mini: %d\n",
               prev_alloc, prev_is_mini, next_alloc, next_is_mini);

    bool new_block_prev_alloc = get_prev_alloc(block);
    bool new_block_prev_is_mini = get_prev_is_mini(block);

    // Case 1: No coalescing (both prev and next are allocated)
    if (prev_alloc && next_alloc) {
        dbg_printf("coalesce_block: Case 1: No coalescing with neighbors. Returning block %p.\n", (void*)block);
        write_block(block, blockSize, false, new_block_prev_alloc, new_block_prev_is_mini);
        return block;
    }
    // Case 2: Coalesce with next block (previous is allocated, next is free)
    else if (prev_alloc && !next_alloc) {
        dbg_printf("coalesce_block: Case 2: Next block %p is free. Coalescing with next.\n", (void*)nextBlock);
        dbg_assert(get_size(nextBlock) > 0 && !get_alloc(nextBlock));

        remove_from_free_list(nextBlock);
        blockSize += get_size(nextBlock);

        write_block(block, blockSize, false, new_block_prev_alloc, new_block_prev_is_mini);
        dbg_printf("coalesce_block: Coalesced block (current + next) is %p, new size %zu.\n", (void*)block, blockSize);
        return block;
    }
    // Case 3: Coalesce with previous block (previous is free, next is allocated)
    else if (!prev_alloc && next_alloc) {
        dbg_printf("coalesce_block: Case 3: Previous block is free. Coalescing with previous.\n");
        block_t *prevBlock;

        if (prev_is_mini) {
            dbg_printf("  Coalescing with previous MINI block.\n");
            prevBlock = (block_t *)((char *)block - mini_block_size);
            dbg_assert(!get_alloc(prevBlock) && get_size(prevBlock) == mini_block_size);
        } else {
            dbg_printf("  Coalescing with previous STANDARD block.\n");
            prevBlock = find_prev(block);
            dbg_assert(prevBlock != NULL && !get_alloc(prevBlock) && get_size(prevBlock) > mini_block_size);
        }

        remove_from_free_list(prevBlock);
        blockSize += get_size(prevBlock);

        new_block_prev_alloc = get_prev_alloc(prevBlock);
        new_block_prev_is_mini = get_prev_is_mini(prevBlock);

        write_block(prevBlock, blockSize, false, new_block_prev_alloc, new_block_prev_is_mini);
        dbg_printf("coalesce_block: Coalesced block (prev + current) is %p, new size %zu.\n", (void*)prevBlock, blockSize);
        return prevBlock;
    }
    // Case 4: Coalesce with both previous and next blocks (both are free)
    else {
        dbg_printf("coalesce_block: Case 4: Both previous and next blocks are free. Coalescing all three.\n");
        block_t *prevBlock;

        if (prev_is_mini) {
            dbg_printf("  Coalescing with previous MINI block.\n");
            prevBlock = (block_t *)((char *)block - mini_block_size);
            dbg_assert(!get_alloc(prevBlock) && get_size(prevBlock) == mini_block_size);
        } else {
            dbg_printf("  Coalescing with previous STANDARD block.\n");
            prevBlock = find_prev(block);
            dbg_assert(prevBlock != NULL && !get_alloc(prevBlock) && get_size(prevBlock) > mini_block_size);
        }

        dbg_assert(get_size(nextBlock) > 0 && !get_alloc(nextBlock));
        remove_from_free_list(prevBlock);
        remove_from_free_list(nextBlock);

        blockSize += get_size(prevBlock) + get_size(nextBlock);

        new_block_prev_alloc = get_prev_alloc(prevBlock);
        new_block_prev_is_mini = get_prev_is_mini(prevBlock);

        write_block(prevBlock, blockSize, false, new_block_prev_alloc, new_block_prev_is_mini);
        dbg_printf("coalesce_block: Coalesced block (prev + current + next) is %p, new size %zu.\n", (void*)prevBlock, blockSize);
        return prevBlock;
    }
}
/**
 * @brief Extends the heap by `size` bytes.
 *
 * This function requests more memory from `mem_sbrk`, initializes the new
 * block as free, and sets up a new epilogue. It then coalesces the new free
 * block with any preceding free block. The new block's prev_alloc and prev_is_mini
 * bits are derived from the *old* epilogue's (now the new block's) header.
 *
 * @param[in] size The amount of memory to extend the heap by, rounded up to `dsize`.
 * @return A pointer to the header of the newly extended and coalesced block,
 * or `NULL` if `mem_sbrk` fails.
 */
static block_t *extend_heap(size_t size) {
    dbg_printf("extend_heap: Extending heap by %zu bytes.\n", size);
    dbg_requires(mm_checkheap(__LINE__));
    void *bp;
    size = round_up(size, dsize);
    dbg_printf("extend_heap: Rounded up size to %zu bytes.\n", size);
    if ((bp = mem_sbrk((intptr_t)size)) == (void *)-1) {
        dbg_printf("extend_heap: mem_sbrk failed.\n");
        return NULL;
    }
    block_t *block = payload_to_header(bp);

    // The old epilogue is now the start of our new extended block
    bool prev_alloc_status_for_new_block = get_prev_alloc(block);
    bool prev_is_mini_status_for_new_block = get_prev_is_mini(block);

    dbg_printf("extend_heap: New block starts at %p. Its prev_alloc is %d, prev_is_mini is %d (from old epilogue).\n",
               (void*)block, prev_alloc_status_for_new_block, prev_is_mini_status_for_new_block);

    // The previous allocation and mini status for this block are inherited from what was the epilogue's header.
    write_block(block, size, false, prev_alloc_status_for_new_block, prev_is_mini_status_for_new_block);

    // Create new epilogue header at the end of the new block
    block_t *new_epilogue = find_next(block);
    write_epilogue(new_epilogue);

    block = coalesce_block(block);
    add_to_free_list(block);

    dbg_printf("extend_heap: Heap extended, new free block %p (size %zu).\n", (void*)block, get_size(block));
    dbg_ensures(mm_checkheap(__LINE__));
    return block;
}

/**
 * @brief Splits a block if it's too large after allocation.
 *
 * If the `block_size` is significantly larger than the `asize` requested,
 * the block is split into an allocated portion and a new free portion.
 * The new free portion is added to the free list.
 * Handles creating mini blocks if remainder size is `mini_block_size`.
 *
 * @param[in] block The block to potentially split (currently allocated).
 * @param[in] asize The adjusted size of the allocated portion.
 */
static void split_block(block_t *block, size_t asize) {
    dbg_printf("split_block: Called for block %p (size %zu), requested asize %zu.\n", (void*)block, get_size(block), asize);
    dbg_requires(get_alloc(block)); // Should be an allocated block passed in

    size_t block_size = get_size(block);
    size_t remainder_size = block_size - asize;

    bool prev_alloc_for_allocated_part = get_prev_alloc(block);
    bool prev_is_mini_for_allocated_part = get_prev_is_mini(block);

    if (remainder_size >= mini_block_size) { // Check if remainder is at least mini_block_size
        dbg_printf("split_block: Splitting block %p. Remaining size %zu is >= mini_block_size %zu.\n", (void*)block, remainder_size, mini_block_size);
        block_t *block_next;

        // Write the allocated part
        // The prev_alloc and prev_is_mini of this allocated block are its original values.
        write_block(block, asize, true, prev_alloc_for_allocated_part, prev_is_mini_for_allocated_part);

        block_next = find_next(block);

        // The new free block's prev_alloc is true because block is allocated
        write_block(block_next, remainder_size, false, true, (asize == mini_block_size));
        dbg_printf("split_block: New free block created at %p, size %zu.\n", (void*)block_next, remainder_size);
        add_to_free_list(block_next);
    } else {
        dbg_printf("split_block: No split needed for block %p. Remaining size %zu is too small (less than %zu).\n", (void*)block, remainder_size, mini_block_size);
        write_block(block, block_size, true, prev_alloc_for_allocated_part, prev_is_mini_for_allocated_part);
    }
    dbg_ensures(get_alloc(block));
}

/**
 * @brief Finds a fit for a given `asize` in the segregated free lists using a best-fit strategy.
 *
 * First, tries to find an exact fit in the mini-block list if `asize` matches.
 * Then, iterates through the standard segregated free lists, starting from the appropriate
 * size class, and returns the best free block (smallest block that is large enough).
 * To mitigate performance degradation, it prioritizes finding an exact fit and
 * may perform a limited search or fallback to a "good enough" fit in larger segregated lists.
 *
 * @param[in] asize The adjusted size of the block to find.
 * @return A pointer to the header of the found free block, or `NULL` if no fit is found.
 */
static block_t *find_fit(size_t asize) {
    dbg_printf("find_fit: Searching for a fit for size %zu.\n", asize);
    block_t *block;
    block_t *best_fit = NULL;      // Initialize best_fit to NULL
    size_t min_diff = (size_t)-1;  // Initialize min_diff to max size_t value

    // IMPORTANT: Handle mini-block requests specifically and ONLY look in the mini_free_list_head
    if (asize == mini_block_size) {
        dbg_printf("find_fit: Checking mini_free_list_head for exact fit.\n");
        if (mini_free_list_head != NULL) {
            dbg_printf("find_fit: Found mini block fit at %p.\n", (void*)mini_free_list_head);
            return mini_free_list_head;
        }
    }

    // For standard block requests:
    // Determine the starting segregated list index
    int index = getSegListi(asize);
    dbg_printf("find_fit: Starting search from standard seglist index %d for size %zu.\n", index, asize);

    // Iterate through segregated lists from 'index' onwards
    for (int i = index; i < num_seg_lists; i++) {
        dbg_printf("find_fit: Checking seglist[%d].\n", i);
        block = free_list[i];
        while (block != NULL) {
            dbg_printf("find_fit: Inspecting free block %p (size %zu, alloc %d).\n", (void*)block, get_size(block), get_alloc(block));
            dbg_assert(!get_alloc(block));
            // Ensure blocks in standard lists are indeed standard size (not mini)
            dbg_assert(get_size(block) >= min_block_size);
            if (get_size(block) >= asize) {
                size_t current_diff = get_size(block) - asize;

                // Optimization: If an exact fit is found, return immediately.
                // This is the most important part for throughput.
                if (current_diff == 0) {
                    dbg_printf("find_fit: Found exact fit at %p (size %zu). Returning immediately.\n", (void*)block, get_size(block));
                    return block; // Return this exact fit
                }

                // If not an exact fit, proceed with best-fit logic
                if (current_diff < min_diff) {
                    min_diff = current_diff;
                    best_fit = block;
                }

                // **NEW OPTIMIZATION (Hybrid First-Fit/Best-Fit for larger lists):**
                // If we are in a segregated list significantly larger than our requested size
                // (e.g., more than 2 buckets past the ideal one), and we've already found
                // *a* fit (`best_fit != NULL`), we might consider taking the current
                // 'best_fit' to avoid iterating through potentially very long lists
                // of much larger blocks, thus improving throughput.
                // The '2' is a tunable constant; adjust based on your seglist granularity.
                if (best_fit != NULL && i > index + 2) {
                    dbg_printf("find_fit: Found a good enough fit in a larger bucket (%p, size %zu). Taking it for performance.\n", (void*)best_fit, get_size(best_fit));
                    return best_fit;
                }
            }
            block = block->free_pointers.next_free;
        }
    }

    if (best_fit != NULL) {
        dbg_printf("find_fit: Found best fit at %p (size %zu).\n", (void*)best_fit, get_size(best_fit));
    } else {
        dbg_printf("find_fit: No fit found for size %zu in standard lists.\n", asize);
    }
    return best_fit;
}
/**
 * @brief Performs a heap consistency check.
 *
 * This function verifies various invariants of the heap, including alignment,
 * header/footer consistency (for free standard blocks), block sizes, heap boundaries,
 * and segregated list integrity (both standard and mini block lists).
 *
 * @param[in] line The line number from which `mm_checkheap` was called.
 * @return `true` if the heap is consistent, `false` otherwise.
 */
bool mm_checkheap(int line) {
    dbg_printf("\n--- mm_checkheap (called from line %d) START ---\n", line);
    block_t *block;
    block_t *prev_block_in_heap = NULL;

    word_t prologue_header_expected = pack(0, true, true, false);
    word_t prologue_header_actual = *((word_t *)mem_heap_lo());
    if (prologue_header_actual != prologue_header_expected) {
        dbg_printf("Line %d: Prologue header problem. Expected 0x%lx, Got 0x%lx.\n", line, prologue_header_expected, prologue_header_actual);
        return false;
    }
    dbg_printf("Heap start: %p, Heap high: %p\n", mem_heap_lo(), mem_heap_hi());
    dbg_printf("Prologue: %p, Header: 0x%lx\n", mem_heap_lo(), prologue_header_actual);


    // Iterate through all blocks in the heap starting from the block right after the prologue header
    for (block = (block_t *)((char *)mem_heap_lo() + wsize); get_size(block) > 0; block = find_next(block)) {
        dbg_printf("Checking block %p: Header 0x%lx (Size %zu, Alloc %d, Prev_Alloc %d, Prev_Is_Mini %d)\n",
                   (void*)block, block->header, get_size(block), get_alloc(block), get_prev_alloc(block), get_prev_is_mini(block));

        // Alignment check
        if ((uintptr_t)(block->payload) % dsize != 0) { // Payload must be aligned
            dbg_printf("Line %d: Block payload not aligned: %p\n", line, (void *)block->payload);
            return false;
        }

        if (!get_alloc(block)) {
            if (get_size(block) == mini_block_size) {
                if (get_size(block) != mini_block_size) {
                    dbg_printf("Line %d: Free mini block size is not %zu at %p (actual size %zu).\n", line, mini_block_size, (void *)block, get_size(block));
                    return false;
                }
            } else {
                word_t *footerp = header_to_footer(block);
                if (block->header != *footerp) {
                    dbg_printf("Line %d: Header and footer mismatch for standard free block at %p. Header: 0x%lx, Footer: 0x%lx (at %p)\n", line, (void *)block, block->header, *footerp, (void*)footerp);
                    return false;
                }
                // Check that standard free block size is at least min_block_size
                if (get_size(block) < min_block_size) {
                     dbg_printf("Line %d: Standard free block size %zu less than min_block_size %zu at %p.\n", line, get_size(block), min_block_size, (void *)block);
                     return false;
                }
            }
        } else { // Allocated block, check its size
            if (get_size(block) < wsize) { // Smallest allocated block is wsize (header only)
                dbg_printf("Line %d: Allocated block size %zu less than minimum wsize %zu at %p.\n", line, get_size(block), wsize, (void *)block);
                return false;
            }
        }

        // Blocks within heap boundaries (excluding the prologue)
        if (!((char *)block >= (char *)mem_heap_lo() + wsize && // Block starts after prologue header
              (char *)block + get_size(block) <= (char *)mem_heap_hi() + 1)) { // Block ends within heap
             dbg_printf("Line %d: Block %p (size %zu) not within heap boundaries [%p, %p].\n", line, (void *)block, get_size(block), mem_heap_lo(), mem_heap_hi());
            return false;
        }

        // Check previous allocation bit consistency
        if (prev_block_in_heap != NULL) { // Skip for the very first user block
            bool actual_prev_alloc = get_alloc(prev_block_in_heap);
            bool stored_prev_alloc = get_prev_alloc(block);
            if (actual_prev_alloc != stored_prev_alloc) {
                dbg_printf("Line %d: Previous allocation bit inconsistency. Previous block %p (actual alloc: %d), Current block %p (stored prev alloc: %d)\n",
                           line, (void *)prev_block_in_heap, actual_prev_alloc, (void *)block, stored_prev_alloc);
                return false;
            }

            // Check previous is mini bit consistency (NEW)
            bool actual_prev_is_mini = (get_size(prev_block_in_heap) == mini_block_size);
            bool stored_prev_is_mini = get_prev_is_mini(block);
            if (actual_prev_is_mini != stored_prev_is_mini) {
                 dbg_printf("Line %d: Previous is mini bit inconsistency. Previous block %p (actual is mini: %d, size %zu), Current block %p (stored prev is mini: %d)\n",
                           line, (void *)prev_block_in_heap, actual_prev_is_mini, get_size(prev_block_in_heap), (void *)block, stored_prev_is_mini);
                 return false;
            }
        }
        prev_block_in_heap = block; // Update for the next iteration
    }
    // Check the epilogue
    if (get_size(block) != 0 || !get_alloc(block)) { // Epilogue should have size 0 and be allocated
        dbg_printf("Line %d: Epilogue header problem. Size: %zu, Alloc: %d at %p\n", line, get_size(block), get_alloc(block), (void *)block);
        return false;
    }
    dbg_printf("Epilogue: %p, Header: 0x%lx\n", (void*)block, block->header);


    // Check epilogue's prev_alloc and prev_is_mini bits with the actual last block in heap
    if (prev_block_in_heap != NULL) { // If there was at least one block before the epilogue
        bool actual_prev_alloc_for_epilogue = get_alloc(prev_block_in_heap);
        bool stored_prev_alloc_for_epilogue = get_prev_alloc(block);
        if (actual_prev_alloc_for_epilogue != stored_prev_alloc_for_epilogue) {
             dbg_printf("Line %d: Epilogue prev_alloc bit inconsistency. Last block %p (actual alloc: %d), Epilogue %p (stored prev alloc: %d)\n",
                           line, (void *)prev_block_in_heap, actual_prev_alloc_for_epilogue, (void *)block, stored_prev_alloc_for_epilogue);
             return false;
        }
        bool actual_prev_is_mini_for_epilogue = (get_size(prev_block_in_heap) == mini_block_size);
        bool stored_prev_is_mini_for_epilogue = get_prev_is_mini(block);
        if (actual_prev_is_mini_for_epilogue != stored_prev_is_mini_for_epilogue) {
             dbg_printf("Line %d: Epilogue prev_is_mini bit inconsistency. Last block %p (actual is mini: %d, size %zu), Epilogue %p (stored prev is mini: %d)\n",
                           line, (void *)prev_block_in_heap, actual_prev_is_mini_for_epilogue, get_size(prev_block_in_heap), (void *)block, stored_prev_is_mini_for_epilogue);
             return false;
        }
    }


    // Check segregated free lists (standard blocks)
    for (int i = 0; i < num_seg_lists; i++) {
        dbg_printf("Checking segregated list[%d]:\n", i);
        block_t *current = free_list[i];
        block_t *prev_in_list = NULL;
        while (current != NULL) {
            dbg_printf("  Free list[%d] block: %p (size %zu, header 0x%lx) | prev_free: %p, next_free: %p\n",
                       i, (void*)current, get_size(current), current->header, (void*)current->free_pointers.prev_free, (void*)current->free_pointers.next_free);

            // All blocks in free list must be marked free
            if (get_alloc(current)) {
                dbg_printf("Line %d: Block in standard free list (seglist %d) is marked allocated at %p!\n", line, i, (void *)current);
                return false;
            }
            // All blocks in standard free list must be standard size
            if (get_size(current) < min_block_size) {
                 dbg_printf("Line %d: Block in standard free list (seglist %d) is smaller than min_block_size (%zu) at %p (size %zu)!\n", line, i, min_block_size, (void *)current, get_size(current));
                return false;
            }
            // Check consistency of prev_free pointers
            if (current->free_pointers.prev_free != prev_in_list) {
                dbg_printf("Line %d: Inconsistent prev_free pointer for block %p in seglist %d. Expected %p, got %p\n",
                           line, (void *)current, i, (void *)prev_in_list, (void *)current->free_pointers.prev_free);
                return false;
            }
            // Check consistency of next_free pointers
            if (current->free_pointers.next_free != NULL) {
                if (current->free_pointers.next_free->free_pointers.prev_free != current) {
                    dbg_printf("Line %d: Mismatched prev_free in next block %p for block %p in seglist %d.\n",
                               line, (void*)current->free_pointers.next_free, (void *)current, i);
                    return false;
                }
            }
            // Check if block is in the correct segregated list 'bucket'
            if (getSegListi(get_size(current)) != i) {
                dbg_printf("Line %d: Block %p with size %zu in wrong segment list (expected %d, got %d).\n", line, (void *)current, get_size(current), i, getSegListi(get_size(current)));
                return false;
            }
            prev_in_list = current;
            current = current->free_pointers.next_free;
        }
    }

    // Check mini block free list
    dbg_printf("Checking mini_free_list_head:\n");
    block_t *current_mini = mini_free_list_head;
    while (current_mini != NULL) {
        dbg_printf("  Mini Free list block: %p (size %zu, header 0x%lx) | next_free: %p\n",
                   (void*)current_mini, get_size(current_mini), current_mini->header, (void*)current_mini->mini_free_pointer.next_free);

        // All blocks in mini free list must be marked free
        if (get_alloc(current_mini)) {
            dbg_printf("Line %d: Block in mini free list is marked allocated at %p!\n", line, (void *)current_mini);
            return false;
        }
        // All blocks in mini free list must be of mini_block_size
        if (get_size(current_mini) != mini_block_size) {
            dbg_printf("Line %d: Block in mini free list has incorrect size %zu at %p (expected %zu)!\n", line, get_size(current_mini), (void *)current_mini, mini_block_size);
            return false;
        }
        // Check for contiguous free blocks that haven't been coalesced (mini blocks)
        block_t *next_in_heap = find_next(current_mini);
        if (get_size(next_in_heap) != 0 && !get_alloc(next_in_heap)) { // Check if next heap block exists and is free
            dbg_printf("Line %d: Adjacent free blocks not coalesced: %p (size %zu) and %p (size %zu).\n", line, (void *)current_mini, get_size(current_mini), (void *)next_in_heap, get_size(next_in_heap));
            return false; // This is an error, should always coalesce
        }

        current_mini = current_mini->mini_free_pointer.next_free;
    }


    dbg_printf("--- mm_checkheap (called from line %d) END ---\n\n", line);
    return true;
}

/**
 * @brief Initializes the heap.
 *
 * Sets up the segregated free lists (standard and mini), creates the initial
 * prologue and epilogue blocks, and extends the heap with an initial free block.
 *
 * @return `true` if initialization is successful, `false` otherwise.
 */
bool mm_init(void) {
    dbg_printf("mm_init: Initializing heap.\n");
    // Initialize standard segregated lists
    for (int i = 0; i < num_seg_lists; i++) {
        free_list[i] = NULL;
        dbg_printf("mm_init: free_list[%d] initialized to NULL.\n", i);
    }
    // Initialize mini-block list
    mini_free_list_head = NULL;
    dbg_printf("mm_init: mini_free_list_head initialized to NULL.\n");

    // Allocate 2 words for prologue and epilogue
    word_t *start = (word_t *)(mem_sbrk(2 * wsize));
    dbg_printf("mm_init: mem_sbrk allocated 2 words, start address %p.\n", (void*)start);

    if (start == (void *)-1) {
        dbg_printf("mm_init: mem_sbrk failed.\n");
        return false;
    }

    start[0] = pack(0, true, true, false);
    dbg_printf("mm_init: Prologue header written at %p: 0x%lx\n", (void*)&start[0], start[0]);

    start[1] = pack(0, true, true, false);
    dbg_printf("mm_init: Initial Epilogue header written at %p: 0x%lx\n", (void*)&start[1], start[1]);


    heap_start = (block_t *)&(start[1]);

    if (extend_heap(chunksize) == NULL) {
        dbg_printf("mm_init: extend_heap failed.\n");
        return false;
    }

    dbg_printf("mm_init: Heap initialized successfully.\n");
    dbg_requires(mm_checkheap(__LINE__));
    return true;

}

/**
 * @brief Allocates a block of memory of at least `size` bytes.
 *
 * This function first adjusts the requested `size` for overhead and alignment.
 * It then searches the appropriate segregated free lists for a suitable free block.
 * If no fit is found, the heap is extended. Finally, the chosen block is
 * marked as allocated and potentially split if it's much larger than requested.
 *
 * @param[in] size The minimum number of bytes requested for the payload.
 * @return A pointer to the payload of the allocated block, or `NULL` on failure.
 */
void *malloc(size_t size) {
    dbg_printf("\nmalloc: Requesting %zu bytes.\n", size);
    dbg_requires(mm_checkheap(__LINE__));

    size_t asize = 0; // Adjusted block size
    size_t extendsize;
    block_t *block;
    void *bp = NULL;

    // Initialize heap if it isn't initialized
    if (heap_start == NULL) {
        dbg_printf("malloc: Heap not initialized. Calling mm_init().\n");
        if (!mm_init()) {
            dbg_printf("Problem initializing heap. Likely due to sbrk\n");
            return NULL;
        }
    }

    // Ignore spurious request
    if (size == 0) {
        dbg_printf("malloc: Request size 0, returning NULL.\n");
        dbg_ensures(mm_checkheap(__LINE__));
        return NULL;
    }


    dbg_printf("malloc: Adjusted size for %zu bytes (payload + header) is %zu bytes.\n", size, asize);

    if (size <= wsize) {
        asize = mini_block_size;
        dbg_printf("malloc: Adjusted size %zu is less than or equal to mini_block_size, set to %zu.\n", size, asize);
    }
    else{
        asize = round_up(size + wsize, dsize);
    }


    block = find_fit(asize);

    if (block == NULL) {
        dbg_printf("malloc: No fit found for size %zu. Extending heap.\n", asize);
        extendsize = max(asize, chunksize);
        block = extend_heap(extendsize);
        if (block == NULL) {
            dbg_printf("malloc: extend_heap failed. Returning NULL.\n");
            return bp;
        }
        dbg_printf("malloc: Heap extended, new block at %p (size %zu).\n", (void*)block, get_size(block));
    }

    dbg_printf("malloc: Block %p selected for allocation. Size %zu.\n", (void*)block, get_size(block));
    dbg_assert(!get_alloc(block)); // Must be a free block

    size_t block_size = get_size(block);

    bool prev_alloc_for_current_block = get_prev_alloc(block);
    bool prev_is_mini_for_current_block = get_prev_is_mini(block);

    remove_from_free_list(block);

    write_block(block, block_size, true, prev_alloc_for_current_block, prev_is_mini_for_current_block);

    split_block(block, asize); // Split might change block's size and allocate a new free block

    bp = header_to_payload(block);
    dbg_printf("malloc: Allocated %zu bytes at %p. Payload at %p.\n", size, (void*)block, bp);

    dbg_ensures(mm_checkheap(__LINE__));
    return bp;
}

/**
 * @brief Frees a previously allocated block of memory.
 *
 * This function marks the block as free, adds it to the segregated free list,
 * and attempts to coalesce it with adjacent free blocks.
 *
 * @param[in] bp A pointer to the payload of the block to be freed.
 */
void free(void *bp) {
    dbg_printf("\nfree: Freeing payload at %p.\n", bp);
    dbg_requires(mm_checkheap(__LINE__));

    if (bp == NULL) {
        dbg_printf("free: NULL pointer passed, doing nothing.\n");
        return;
    }

    block_t *block = payload_to_header(bp);
    size_t size = get_size(block);
    dbg_printf("free: Block header at %p, size %zu, alloc %d.\n", (void*)block, size, get_alloc(block));
    dbg_assert(get_alloc(block));

    block_t *new_block = coalesce_block(block);
    add_to_free_list(new_block);
    dbg_printf("free: Block %p freed and coalesced into %p (new size %zu).\n", (void*)block, (void*)new_block, get_size(new_block));
    dbg_ensures(mm_checkheap(__LINE__));
}

/**
 * @brief Reallocates a previously allocated block of memory to a new `size`.
 *
 * This function changes the size of the memory block pointed to by `ptr` to
 * at least `size` bytes. It handles various edge cases: `size` is 0 (free),
 * `ptr` is `NULL` (malloc), and standard reallocation (malloc, copy, free).
 *
 * @param[in] ptr A pointer to the payload of the block to reallocate.
 * @param[in] size The new minimum size for the payload.
 * @return A pointer to the payload of the reallocated block, or `NULL` on failure.
 */
void *realloc(void *ptr, size_t size) {
    dbg_printf("\nrealloc: Reallocating %p to %zu bytes.\n", ptr, size);
    dbg_requires(mm_checkheap(__LINE__));

    if (size == 0) {
        dbg_printf("realloc: Size is 0, calling free(%p).\n", ptr);
        free(ptr);
        dbg_ensures(mm_checkheap(__LINE__));
        return NULL;
    }

    if (ptr == NULL) {
        dbg_printf("realloc: Pointer is NULL, calling malloc(%zu).\n", size);
        void *newptr = malloc(size);
        dbg_ensures(mm_checkheap(__LINE__));
        return newptr;
    }

    block_t *block = payload_to_header(ptr);
    size_t old_payload_size = get_payload_size(block);
    dbg_printf("realloc: Original block at %p, current payload size %zu, total size %zu.\n", (void*)block, old_payload_size, get_size(block));

    void *newptr = malloc(size);
    dbg_printf("realloc: New allocation at %p for size %zu.\n", newptr, size);

    if (newptr == NULL) {
        dbg_printf("realloc: New malloc failed. Returning NULL.\n");
        return NULL;
    }

    size_t copysize = old_payload_size;
    dbg_printf("realloc: Original payload size: %zu.\n", copysize);
    if (size < copysize) {
        copysize = size;
        dbg_printf("realloc: New size %zu is smaller, copying %zu bytes.\n", size, copysize);
    } else {
        dbg_printf("realloc: Copying %zu bytes from old block.\n", copysize);
    }
    memcpy(newptr, ptr, copysize);

    dbg_printf("realloc: Freeing old block %p.\n", ptr);
    free(ptr);

    dbg_printf("realloc: Reallocation complete. New pointer %p.\n", newptr);
    dbg_ensures(mm_checkheap(__LINE__));
    return newptr;
}

/**
 * @brief Allocates memory for an array and initializes it to zero.
 *
 * Allocates memory for `nmemb` elements, each of `size` bytes, and initializes
 * the allocated memory to all zeros. It handles potential multiplication overflow.
 *
 * @param[in] elements The number of elements in the array.
 * @param[in] size The size of each element in bytes.
 * @return A pointer to the allocated and zero-initialized memory, or `NULL` on failure.
 */
void *calloc(size_t elements, size_t size) {
    dbg_printf("\ncalloc: Requesting %zu elements of %zu bytes each.\n", elements, size);
    dbg_requires(mm_checkheap(__LINE__));

    void *bp;
    size_t asize;

    if (elements == 0 || size == 0) {
        dbg_printf("calloc: Elements or size is 0, returning NULL.\n");
        return NULL;
    }
    if (__builtin_mul_overflow(elements, size, &asize)) {
        dbg_printf("calloc: Multiplication overflow detected. Returning NULL.\n");
        return NULL;
    }
    dbg_printf("calloc: Total requested size: %zu bytes.\n", asize);


    bp = malloc(asize);
    dbg_printf("calloc: Malloc returned %p for total size %zu.\n", bp, asize);
    if (bp == NULL) {
        dbg_printf("calloc: Malloc failed. Returning NULL.\n");
        return NULL;
    }

    // Initialize all bits to 0
    dbg_printf("calloc: Zeroing %zu bytes at %p.\n", asize, bp);
    memset(bp, 0, asize);

    dbg_ensures(mm_checkheap(__LINE__));
    return bp;
}

/*
 *****************************************************************************
 * Do not delete the following super-secret(tm) lines!                       *
 * *
 * 53 6f 20 79 6f 75 27 72 65 20 74 72 79 69 6e 67 20 74 6f 20               *
 * *
 * 66 69 67 75 72 65 20 6f 75 74 20 77 68 61 74 20 74 68 65 20               *
 * 68 65 78 61 64 65 63 69 6d 61 6c 20 64 69 67 69 74 73 20 64               *
 * 6f 2e 2e 2e 20 68 61 68 61 68 61 21 20 41 53 43 49 49 20 69               *
 * *
 * 73 6e 27 74 20 74 68 65 20 72 69 67 68 74 20 65 6e 63 6f 64               *
 * 69 6e 67 21 20 4e 69 63 65 20 74 72 79 2c 20 74 68 6f 75 67               *
 * 68 21 20 2d 44 72 2e 20 45 76 69 6c 0a c5 7c fc 80 6e 57 0a               *
 * *
 *****************************************************************************
 */

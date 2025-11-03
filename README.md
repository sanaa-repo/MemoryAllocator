# Memory Allocator

## Overview

This project implements a **64-bit struct-based implicit free list memory allocator**. It efficiently manages dynamic memory allocation using **segregated free lists**, **best-fit allocation**, and **mini-block optimization**.

The allocator supports the following operations:

- `malloc`
- `free`
- `realloc`
- `calloc`

**Key features**:

- **Segregated free lists** in powers of two for 14 different block size buckets, optimizing allocation efficiency.
- **Mini blocks** and footerless allocated blocks to improve memory utilization.
- **Best-fit allocation** with a "best enough" strategy for faster throughput.
- **Coalescing** of adjacent free blocks to reduce fragmentation.
- **Heap consistency checking** for debugging and correctness.

---

## File Structure

- `mm.c` — Main allocator implementation  
- `memlib.h` / `memlib.c` — Memory library simulation (provided by course)  
- `mm.h` — Header file for allocator interface  

---

## Usage

Include `mm.h` in your project and call standard memory allocation functions:

```c
#include "mm.h"

int main() {
    int *arr = malloc(10 * sizeof(int));
    if (arr != NULL) {
        // Use allocated memory
        free(arr);
    }
    return 0;
}

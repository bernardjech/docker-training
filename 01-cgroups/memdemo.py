#!/usr/bin/env python3

chunks = []
chunk_size = 10_000_000

while True:
    chunk = bytearray(chunk_size)

    # Touch each page so the kernel really accounts the memory.
    for i in range(0, chunk_size, 4096):
        chunk[i] = 1

    chunks.append(chunk)

    print(f"{len(chunks) * 10} MB", flush=True)

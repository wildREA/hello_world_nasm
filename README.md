# hello_world_nasm

Small NASM x86 (32-bit) hello world project.

## Project

This repository contains a minimal Assembly program in `hello_world.asm` that prints a message and exits through Linux syscalls.
The purpose was for "can I write Assembly" before writing a bootloader in an actual project later.

## Assemble, Link, and Run

Use the following command:
`nasm -f elf32 hello_world.asm && ld -m elf_i386 hello_world.o -o hello_world && ./hello_world`

The 32-bit architecture must be specified, otherwise you may encounter issues with running the program if you're on a 64-bit system (16-bit ones are incompatible).

## What I Learned (OS Dev Notes)

Learning notes and references are in `what_I_leart/`:
- `what_I_leart/docs_read.md`: OSDev and Assembly references I read.
- `what_I_leart/notes.md`: personal notes about Assembly basics, registers, `int 0x80`, memory sections, and cross-compiler concepts.
- `what_I_leart/DISCLAIMER.md`: note about ongoing development of learning files.

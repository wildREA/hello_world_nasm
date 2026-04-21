# Assembly and Hardware

Assembly, or specifically an assembly language, is a kind of programming language that turns one of, if not the most, low-level possible code into machine code. Now, this "assembly code" is actually not called code. It's called "symbolic code", which is easier for humans to understand. This transition exists because the machine code is obscure for mortals as they only consist of 1's (ON) and 0's (OFF).

Let's get the number 1 from binary, which is the numeric used by machine code:
- 0011 = 2... Ok, so it's 0+0+1+1?
- 1000 = 4... Nevermind.

How it actually works:
```
bit:  0   0   0   0   0   0   0   1
val:128  64  32  16   8   4   2   1
```

| UTF-8 |  Binary  |
|------ | -------- |
|   0   | 00000000 |
|   1   | 00000001 |
|   2   | 00000010 |
|   3   | 00000011 |
|   4   | 00000100 |
|   5   | 00000101 |
|   6   | 00000110 |
|   7   | 00000111 |
|   8   | 00001000 |

This is basically what's translated by assembly, or technically "symbolic", code through compilation from source code (usually `.s` (source) files). This is binary, though, so it's usually for networking (how I learnt binary), but it'd be different for ASCII (text), which is a map of the UTF-8- or 16 standard, where bits are converted into decimals, and then that decimal value is mapped to an ASCII character.

For example on how to do it manually so it's better understood:
```
binary:                  0   0   1   1   0  0  0  1
index (bits position):   7   6   5   4   3  2  1  0
value of bits:          128  64  32  16  8  4  2  1
```

Bits positions are based off the base to the power of 2.
From the selected byte (8-bit), we can easily convert it as conversion is pure addition.
```
32 + 16 + 1 = 49: decimal
```

Fun fact:
- 0 or 1 is a bit.
- A byte is an 8-bit data item.
- Half a byte size is called a nibble.

A processor generally supports certain data sizes:
- Word: a 2-byte (16-bits) data item.
- Double word: a 4-byte (32-bit) data item.
- Quad word: an 8-byte (64-bit) data item.
- Paragraph: a 16-byte (128-bit) area.
- Kilobyte: 1.024 bytes.
- Megabyte: 1.048.576 bytes.

I'm Euro, bite me.

On the ASCII table, the number '49' is mapped to the ASCII character '1'. Whatever the base is, the mapped number is simply pure. It's not like a char and int variable of '1' or 1 being different. Think of it more as if converting to a single format, if that makes interpretation easier, so the origin format is irrelevant.

Each personal computer that you can find in the average person's home has a microprocessor (e.g. APU, CPU, DSP, GPU, NPU, ASIC, CISC, RISC, etc.). That processor manages arithmetic, logical, and control activities. These activities are dealt with in machine code. And so now it's more clear that due to the obscurity of machine code, and not wanting to make some weird documentation that just feel more like an obfuscation of the code, assembly code exists.

A processor gets numeric data from memory to register. There are two types of memory addresses:
- Absolute address: a direct reference to a location in memory.
- Segment address: an offset reference, elaborately a starting address of a memory segment with the offset value.

## Basic Syntax

An assembler is split into three sections:
- .data: used to declaring initialized data and various constant values—, file names, buffer size, etc.; cannot change at runtime.
  - Syntax: `section .data`
- .bss: used to declare variables
  - Syntax: `section .bss`
- .text: used to keep actual code
  - Syntax:
    ```
    section .text
      global _start
    _start:
    ```

Some of the 32-bit data registers are used to define variables to use later. Assembly code is based off of statements, and there's one per line. Statements follow a certain format:
```
[label]   [instruction mnemonic/directive]    [operands: destination, source]    [;comment]
```

Mnemonics are symbolic names used to represent machine instructions.
A whole line like `mov eax, 4 ;...` is referred wholly, and simply, as an 'instruction'.

Directives are similar to instruction mnemonics. Those would for example be "msg (label) db... (directive, assembler builds into memory)"

A quick note:
- Labels mark addresses and have no indentation.
- Directives builds memory through assembler and have a simple line format;
  - At most the formatting is aligning the directive from its label.
- Instructions are executed by the CPU and have a column-style readability format (at least it's common).

### Basic Understanding of Registers

eax = [ 32 bits total ]
        └── ax (lower 16)
             ├── ah (upper 8)
             └── al (lower 8)

Example on writing to the registers:
```
mov eax, 0x12345678
mov ax, 0xFFFF
```

Result -> `0x1234FFFF`
The upper half is left untouched, while vice versa was modified.
And for example for the 64-bit register, rax, it just takes that to a higher size, but has the same concept.

### Reason for Backward Compatibility

Old CPUs like the Intel 8086 only had 16-bit registers, but then came the Intel 80386 that expanded to 32-bit. And instead of replacing/removing the registers, they were just expanded.

This is delightful for learning 32-bit registers as in Assembly the 16-bit registers sitting on a bike, 32-bit registers riding a bike with training wheels, and 64-bit registers is like riding the actual bike without help. It's a middle-ground between 16-bit and 64-bit registers. Since real mode (16-bit) is, usually, only used for BIOS before switching to the protected mode (32-bit). The actual program(s), like CachyOS, would run in long mode (64-bit) for modern systems. It's possible to make something useful without long mode, but that'd be like larping Terry A. Davis. Possible, but even TempleOS isn't useful, just a fun abstraction made real from divine intervention.

Example of compatible modes:
```
Architecture:                x86_64
  CPU op-mode(s):            32-bit, 64-bit (supports both protected- and long mode)
```

### Order of Syntax

For `int 0x80`:
- `eax` = syscall number
- `ebx` = first argument
- `ecx` = second argument
- `edx` = third argument

Example of exit syscall:
```
    mov eax, 1      ;sys_exit (system call number)
    mov ebx, 0      ;exit status code
    int 0x80        ;call kernel
```

Here the code is passing argument #1 to syscall #1. As the previous example for `int 0x80` shows that the extended accumulator requires a syscall number.
A call in assembly means to jump from a function and remember where you can from. Mechanically, a syscall pushes the return address onto stack, jumps to function, and later `ret` jumps back. So it's more like "go there, do stuff, then come back here".

### What's `int 0x80`?

The mental model to keep is that CPU triggers a software interrupt -> kernel takes controls -> reads registers -> executes syscall -> returns. It's like a hardware-level function call into the OS.

Mental model summary:
- `db` (define byte): raw bytes in memory
- `$ - msg`: assembler calculates size (end of line ($) minus address of msg)
- `sys_exit`: kernel function #1
- registers: argument slots, not "variables"
- `int 0x80`: switch from user-mode to kernel-mode
- `call`: jump and remember return address

# GCC Cross-Compiler
A cross-compiler runs on a host platform, but generates executables for a target platform (they possibly differ in CPU, OS, or exec formats).

The host platform is the current operating system (e.g. the one building the target) as the target is the operating system being made. Keep in mind that the two will always differ and not be the same.

A cross-compiler is used (in this case GCC's) to ensure unexpected anomalies don't occur during development. The compiler will otherwise assume the code is running on the host operating system.

## Le's ge' it!

### Besides the aforementioned—Why?

The compiler has to know the correct target platform (identities: CPU, OS), and will not know by itself with crossing what the target is and could be something entirely different, creating issues down the road during future development.

### Recommended Compiler

The, personally, recommended option is to use the GNU Compiler Collection (GCC) Cross-Compiler, and the newest version of it. It's self-explanatory and many easy deductions can be made if you were to compile a GCC 4.8.0 cross-compiler using GCC 4.6.3. It doesn't seem to be an, unverified, issue vice versa, but just match the two to be sure little-to-no trouble appears along the journey.

Command to print current compiler version:
```
gcc --version
```

g++ is for C++ and isn't personally preferred if it can be avoided. Theoretically and in some pragmatic areas it does work the same, but presumably with limitations due to the design towards C++ compared to the GCC cross-compiler, initially, for C. (Some crazy people use G++ for C.)

### Recommended GNU Binary Utilities (Binutils)

It's generally recommended to use the latest version of Binutils. However, not all combinations of GCC and Binutils work together. Therefore, and to the contrary, use a version of Binutils that was released around the same time as the GCC being used.

Order of Personal Priority:
GCC > Binutils: Find a GCC version to use, then a corresponding, working, Binutils version.

Command to print current binutils version:
```
ld --version
```

### Deciding the target platform

If the tutorial, Bare Bones, from the OSDev Wiki is being followed, then the targeted platform to build a cross-compiler for would be `i686-elf`.
https://wiki.osdev.org/Bare_Bones

### Notes on arm-none-eabi-gcc

There's a prebuilt package on apt-get for Debian/Ubuntu, gcc-arm-none-eabi. However, you shouldn't use it as it doesn't have a libgcc.a or any freestanding C header files like stdint.h.
Instead build it yourself with arm-none-eabi as the $TARGET.

## Preparing for the build

wasdwasd

### Installing Dependencies

The dependencies listed for building GCC are from the OSDev Wiki: https://wiki.osdev.org/GCC_Cross-Compiler#Installing_Dependencies

The requirements are listed under 'Preparing for the build' and a list of dependencies are listed as well.
Command for Arch users on dependencies:
```
sudo pacman -Syu; sudo pacman -S base-devel gmp libmpc mpfr;
```

Furthermore, you need to install Texinfo for Binutils. For GCC you need to have installed GMP (lib for precise arbitrary arithmetic; limit is available memory), MPC (minimalist CLI interface), and MPFR (lib for multi-precision floating point).

Texinfo 5.x (or later) is supposedly incompatible with Binutils 2.23.2. Either install an older version of Texinfo that's compatible, or install Binutils 2.24 (or newer).

CLooG is generally deprecated due to its dropped support from GCC for its 5.x releases. Same goes with many distros like Gentoo in December 2022.

GCC requires at least ISL version 0.15.

If using Cygwin, install the `libintl-devel` package or you won't be able to build a cross-compiler

### Downloading the Source Code

Both the GCC and Binutils source code are needed to build the cross-compiler and binary utilities.
Source Code:
- Binutils: https://ftp.gnu.org/gnu/binutils/?C=M;O=D
- GCC: 

## The Build

Now it's time to decide where to install the compiler. It's dangerous and a very bad idea to install it into system directories as it accidentally overwriting the system compiler is bad. Installing the compiler in `$HOME/opt/cross/` is a good idea.

### Preparation

Use these build flags:
- `--with-sysroot`: Enables sysroot support in the cross-compiler, pointing to a default empty directory. The linker refuses the use of symbols by default despite GCC being able to handle both cases at runtime.
- `--disable-nls`: Disables native language support for binutils. Optional, but reduces compile time and dependencies. It results in English diagnostics (assumingly to opt out of any system-preferred language), which others on the OSDev Wiki forums can understand.
- `disable-werror`: Disables warning inclusion for errors.

### GNU Debugger (GDB)

If the current computer architecture is different from the OS's (developing ARM and running x86_64 or vice versa), and GDB is being used, then it has to be cross-compiled separately. It's technically part of Binutils, but resides in a separate directory nonetheless.

In this case, the build flags—`--disable-nls`, `--with-sysroot`—seems to have no effect (if using GDB).

### GNU Compiler Collection (GCC)

This step might take a few minutes to run, but for make commands the `-j` flag can be used to specify a parallelizing run of `n` jobs. (E.g. `make -j 4 all-gcc`.)

In this step it's time to build libgcc, a low level library that is expected at compile time by the compiler. Linking against the library provides integer, floating point, decimal, stack unwinding (useful for exception handling), and other support functions.

Do not use `make && make install` as that'd build too much as some GCC components may not be ready for the unfinished operating system.

Use these build flags:
- `--disable-nls`: Same as the aforementioned definition (Preparation).
- `--without-headers`: Dismisses reliance on C library (standard or runtime) for the target.
- `--enable-languages`: Specifies which language frontends to compile instead of every support ones.

## Using the New Compiler

What now exists is referred to as a 'naked' cross-compiler as it doesn't have access to a C library or C runtime yet. That makes usage of most standard includes unavailable or have the inability to create runnable binaries.

Command to test if the custom cross-compiler even exists: (Should have the same version as the source code's GCC):
```
$HOME/opt/cross/bin/$TARGET-gcc --version
```

If the source code used is GCC 15.2, then the output should result in the same.

This naked cross-compiler cannot compile normal C programs as it lack the standard library, which defines two different kinds of executing environments: Freestanding and hosted. As per OSDev Wiki, quoting, "While the definition might be rather fuzzy for the average application programmer, it is pretty clear-cut when you're doing OS development."

This might be generally true, but is nonetheless easy enough to understand either way. A freestanding environment is for example a kernel, while the user space is hosted.

A freestanding environment only needs to provide a subset of the C library: `float.h, iso646.h, limits.h, stdalign.h, stdarg.h, stdbool.h, stddef.h, stdint.h, stdnoreturn.h`. All of them consist of `typedef s` and `#define s`, which can be implemented without the need of a single `.c` file for declaration (and definition if no `.h` file is used).

In order to simply invoke the cross-compiler via `$TARGET-gcc`, add `$HOME/opt/cross/bin/` to the `$PATH`.
```
export PATH="$HOME/opt/cross/bin:$PATH"
```

This exports a global variable 'PATH' and has the value of the path to the cross-compiler by prepending the directory's absolute path to look for an executable from the environment variable `$PATH`.

### Target- vs Host Compiler

Do not confuse `$TARGET-gcc` with `gcc`. The differences are that `gcc` builds binaries that run on the host machine, while the contrary builds for the target architecture/ABI. The target binary might not even run on the host system.

In a nutshell,
- `gcc hello.c -o hello` would compile for *this* machine (host platform).
- `$TARGET-gcc hello.c -o hello` would compile for *that* machine (target platform).

In this case, the documented target is for the 32-bit i686-elf architecture—family of the x86 architecture.
To be be sure which platform a file is built for, run a check:
```
file hello
```

Host build:
`ELF 64-bit LSB executable, x86-64, ...`

Cross (target) build:
`ELF 32-bit LSB executable, 80386, ...`

## Troubleshooting

### Redundant Consistency

Commands are to be typed carefully. But it's usually not that big of an issue as most of the time the compiler just won't be built through each command given if something is off. This is a different variable concerning incorrect usage of build flags.

The `PATH` variable has to be set for every shell instance unless provided in a shell profile. For Arch it's added to the (hidden) `.bash_profile` in the user-home directory.

#### ld: cannot find crt0.o
#### ld: cannot find -lc

The startup object contains an entry point `_start`, which sets up an environment and calls `main`. However, due to the cross-compiler being built with a freestanding target—i686-elf, it has no OS, libc, or runtime. By default GCC is wrong.

In order to fix this issue, the required flags are needed during compilation:
- `ffreestanding`: Dismisses reliance on standard libraries and OS support.
- `nostdlib`: Excludes check for standard library definitions.

E.g. to compile with a 'naked' compiler:
```
$TARGET-gcc -nostdlib -ffreestanding test_compiler.c -o test_compiler
```

#### ld: cannot find -lgcc

#### Binutils 2.9

#### Building GCC: the directory that should contain system headers does not exist

### GCC libsanitizer failing to build

### Building LibGCC: pthreads.h not found

## Advancement

Using such a simple cross-compiler will be enough for some time, but at some point it'd be better to have the compiler automatically include system headers and libraries. The way to undergo this change would be to build an OS-specific toolchain: https://wiki.osdev.org/OS_Specific_Toolchain.

# Bare Bones (from bootloader to OS)
Many OSDevs make their own bootloader, but in this case the GRUB bootloader is used. However, the kernel will be passed a very minimal environment that lacks a stack with virtual memory disabled, and where the hardware is not yet initialized. There exists a Multiboot Standard that dscribes an easy interface between the bootloader and the operating system.

There are global variables the bootloader searched for called a 'multiboot header'. It requires some magic values to be put in to work, so that the bootloader knows how to pass control over to the operating system.

## Bootstrapping Assembly

The GNU toolchain is used, and that means a self-built GCC cross-compiler (minimal without setup). And in this case the GNU Assembler should also be used for seamless integration between the two. A multiboot header has to be defined very early in the kernel binary so that the bootloader recognizes it.

# Stack Registers

# Assembly Registers

## Data Registers

Four 32-bit registers are used for arithmetic, logical, and other operations.
Possible use cases:
- As complete 32-bit registers of this type: EAX, EBX, ECX, EDX.
- Lower halves of the 32-bit registers can be used as 16-bit ones: Aforementioned non-'E' data registers.
- Between the Aforementioned 32-bit and 16-bit acceptable registers can be used as 8-bit data registers: AH, AL, BH, BL, CH, CL, DH, DL.

32-bit registers              16-bit registers
      |                             |
      ↧  31      16 15   8 7     0  ↧
     EAX |         |  AH  |  AL  | AX  Accumulator
     EBX |         |  BH  |  BL  | BX  Base
     ECX |         |  CH  |  CL  | CX  Counter
     EDX |         |  DH  |  DL  | DX  Data


Some of the registers have specific uses in arithmetical operations:
- AX is the primary accumulator; it's used for I/O and most arithmetic instructions. (E.g. multiplication operation, one operand is stored in EAX or AX or AL register to the size of the operand.)
- BX is the base register; it can be used in indexed addressing.
- CX is the count register; the ECX, CX registers store a loop count in iterative operations.
- DX is the data register; it's also used for I/O operations, as well as the ZX register along with itself for multiplication and division operations involving large values.

## Pointer Registers

wasd

### Instruction Pointer (IP)

wasd

### Stack Pointer (SP)

wasd

### Base Pointer (BP)

wasd

## Index Registers

### Source Index (SI)

wasd

### Destination Index (DI)

wasd

## Source Registers

### Overflow Flag (OF)

### Direction Flag (DF)

### Interrupt Flag (IF)

### Trap Flag (TF)

### Sign Flag (SF)

### Zero Flag (ZF)

### Auxiliary Carry Flag (AF; personally ACF)

### Parity Flag (PF)

### Carry Flag (CF)

## Segment Registers

### Code Segment (CS)

### Data Segment (DS)

### Stack Segment (SS)

### Extra Segment (ES)

### Function Segment (FS)

### Functional Group Segment (GS; personally FGS)

# Security

## Low-level Protection Mechanisms

### Ring 0

This is the kernel-mode or 'supervisor' mode. This level has the most access to resources and least protection. Interrupt handlers run in this mode. An OS initially runs in this mode until opt out of it.

### Ring 1 and 2

These two rings are mostly use for device drivers, offering more protection but less than ring 3.

### Ring 3

Most OS applications use this ring level and is referred to as either 'user land' or 'user space. This level has the most protection and least access to resources.

### Info on Rings

Most OS's only use ring 0- and 3 because ring 1 and 2 are unneeded—even device drivers can run either ring (0 3).

System calls are used to interface between the two common rings used (0 and 3).

### I/O Privilege Level

### Paging

### Segmentation

## High-level Protection Mechanisms

## Programming Language Specific Security (Assembly/C/C++)

Most operating systems (at least around the OSDev community as heard of) trust user input completely (I personally wouldn't). It's possibly due to the understood where others are 'fighting' to get a driver working or stable. However, production level code should not have fundamental security problems. (Read below about fundamental overflows-as-a-topic.)

### Stack-based Overflows

Many OSDev projects trust integers and offsets loaded by ELF files and freely execute and store data at the addresses.

Problems can arrive from heap-based ramifications if the user for example sets a size to a negative value of an unsigned integer ((unsigned) -1). The allocation will allocate 0 bytes. Most usermode heaps allocate space for the headers and no data, therefore causing a heap overflow controllable by the user. (Read below about heap-based overflows.)

### Heap-based Overflows

They are fundamentally different from stack-based overflows and are specific to each allocator.

You can detect them inside an OS by setting 'poison values' for each member of the control structures on free or allocation and checking them before operations.
Linux uses LIST_POISON1 and LIST_POISON2.

### Integer-based Overflows

Integer overflows don't cause direct impact, unlike stack- or heap-based ones. However, they result in these types of bugs (usually heap-based) later on in the code.

If, for example, an application is parsing data or file format can have issues if there is no verification on the size read from the user, which causes a large problem—and potentially more—down the road. Some areas this happens are with ELF parsers (like segment/program/entry point offset into the file), network parsers, read/write/seek implementations.

Always verify that input from a user is within range of the data the code is going to process it with. Additionally check for integer-based problems on each math operation done using user-supplied data.

### Prevention

A great asset to secure systems (hobby OSes are tacitly understood to be exempt) is to read over the PaX project documentation: https://pax.grsecurity.net/docs/

Nonetheless, hobby OS projects can also use most of these ideas in their systems. Most current kernel protections (Windows/BSD) are based on these schemes. However, it is not magic. These mechanisms don't prevent corruption of in memory data. It instead makes it very difficult to use the corruption for elevated privileges/advantage.

# Context Switching
https://wiki.osdev.org/Context_Switching#Hardware_Context_Switching

# Task State Segment
A Task State Segment (TSS) is a binary data structure specific to the IA-32 and x86-64 architectures. It holds information about a task.

- In Protected Mode the TSS is generally used for Hardware Task Switching (HTS), where each individual Task has its own TSS.
- For software multitasking, one or two are generally used, as they allow entrance to Ring 0 code after an interrupt.
- In Long Mode the TSS has a separate structure and is used to change the Stack Pointer (SP) after an interrupt or permission level change.

A TSS does not save registers automatically, so it has to be manually updated.

## Protected Mode

# Stack
A stack is a datastructure. You can pop elements to and from it respectively. Different variants are FIFO (first in, first out), FILO (first in, last out) or LIFO (last in, first out).

In many architectures, and X86 alike, there is one stack used for code execution. It's used to store return pointers when calling routines, but can also store temporary data and local variables on it.

## Stack theory

Careful implementation of kernel.
If using segmentation, the DS segment should be configured to have its base at the same address as SS does.
Otherwise problems with passing pointers to local variables into functions will happen, because normal GPRs can't access the stack the way you might think.

CDECL conventions: https://wiki.osdev.org/Stack

# Heap
A heap is a fractionator to the a page. It supplants a higher level of memory management that deals with larger chunks of memory.

Most operating systems allocate memory based on pages or larger chunks. Pages on X86 and X64 architectures are generally 4KB, but can be larger.

Smaller allocations would waste an entire space (e.g. needing only 32 bytes and allocate an entire 4KB page).
Most applications and kernels implement a second memory management scheme—in this case of context a heap.

A heap would break strips of a page into smaller parts as requested. Applications in most operating systems also have their own heap implementation separate from a kernel's as part of the (C) standard library.

To design a (non-)legal proprietary memory system: https://wiki.osdev.org/Memory_management

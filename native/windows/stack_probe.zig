//! What Rust's MSVC target takes from the MSVC CRT and the rest of the
//! runtime does not supply: `__chkstk`, the stack probe LLVM calls before a
//! frame larger than a page, and `_fltused`, which code using floating point
//! refers to.
//!
//! Both are from Zig's compiler-rt (MIT), and they are all of it the host
//! needs. The whole of it would define again the integer and float helpers
//! that Rust's compiler_builtins in host.lib already defines, and lld-link
//! refuses the duplicates.

/// Weak: an app that uses floating point brings its own.
var fltused: c_int = 1;

/// Touches each page of the `%rax` bytes below the stack pointer, so the
/// guard page moves down one page at a time, and leaves the stack pointer as
/// it was: the x86_64 `__chkstk` of the MSVC CRT.
fn chkstk() callconv(.naked) void {
    asm volatile (
        \\         pushq  %%rcx
        \\         pushq  %%rax
        \\         cmpq   $0x1000,%%rax
        \\         leaq   24(%%rsp),%%rcx
        \\         jb     1f
        \\ 2:
        \\         subq   $0x1000,%%rcx
        \\         testq  %%rcx,(%%rcx)
        \\         subq   $0x1000,%%rax
        \\         cmpq   $0x1000,%%rax
        \\         ja     2b
        \\ 1:
        \\         subq   %%rax,%%rcx
        \\         testq  %%rcx,(%%rcx)
        \\         popq   %%rax
        \\         popq   %%rcx
        \\         retq
    );
}

comptime {
    @export(&chkstk, .{ .name = "__chkstk" });
    @export(&fltused, .{ .name = "_fltused", .linkage = .weak });
}

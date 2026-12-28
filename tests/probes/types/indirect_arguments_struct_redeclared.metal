// EXPECT: valid
// DISASM: OpTypeFloat 32
// Without the Metal library a program may use the name for a struct of its own.
struct MTLDrawPatchIndirectArguments { float only; };
kernel void k(device MTLDrawPatchIndirectArguments* p [[buffer(0)]]) { p[1].only = p[0].only; }

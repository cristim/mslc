// EXPECT: valid
// DISASM: BuiltIn FragStencilRefEXT
// DISASM-MATCH: OpDecorate %[A-Za-z_0-9]+ Location 0
// MSL 5.2.3.5: stencil and depth are not colour attachments either.
struct O { uint s [[stencil]]; float d [[depth(less)]]; half4 c; };
fragment O f() { O o; o.s = 1u; o.d = 0.5; o.c = half4(1.0h); return o; }

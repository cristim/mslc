// EXPECT: valid; c is Location 0, stencil and depth are built-ins
struct O { uint s [[stencil]]; float d [[depth(less)]]; half4 c; };
fragment O f() { O o; o.s = 1u; o.d = 0.5; o.c = half4(1.0h); return o; }

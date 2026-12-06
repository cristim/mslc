// EXPECT: error cannot be used in a fragment function with [[early_fragment_tests]]
struct O { float4 c [[color(0)]]; uint s [[stencil]]; };
[[early_fragment_tests]] fragment O f() { O o; o.c = float4(0); o.s = 1u; return o; }

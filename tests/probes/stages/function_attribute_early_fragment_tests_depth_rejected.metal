// EXPECT: error cannot be used in a fragment function with [[early_fragment_tests]]
struct O { float4 c [[color(0)]]; float d [[depth(any)]]; };
[[early_fragment_tests]] fragment O f() { O o; o.c = float4(0); o.d = 1.0; return o; }

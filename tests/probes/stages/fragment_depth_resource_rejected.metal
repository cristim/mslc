// EXPECT: error has no memory layout
struct O { texture2d<float> d [[depth(any)]]; };
fragment O f() { O o; return o; }

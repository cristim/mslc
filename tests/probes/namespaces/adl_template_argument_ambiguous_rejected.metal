// EXPECT: error ambiguous
// Refs #561 (C++17 [basic.lookup.argdep]/2). The file-scope f and the one the template argument's namespace adds
// are equally good; clang++ refuses the call.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Box { T v; };
namespace N { struct T { uint x; }; uint f(Box<T> b) { return 8u; } }
uint f(Box<N::T> b) { return 2u; }
kernel void k(device uint *o [[buffer(0)]]) { Box<N::T> b; b.v.x = 1u; o[0] = f(b); }

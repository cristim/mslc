// EXPECT: error function "f" is not a builtin mslc recognises, and it is not a function declared in this file
// C++17 [basic.lookup.argdep]/2: S::f is not found through an enumerator of S.
#include <metal_stdlib>
using namespace metal;
struct S { enum K { a = 1 }; static int f(K) { return 1; } };
kernel void k(device int *o [[buffer(0)]]) { o[0] = f(S::a); }

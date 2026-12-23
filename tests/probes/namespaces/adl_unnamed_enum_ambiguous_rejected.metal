// EXPECT: error ambiguous
// Refs #560 (C++17 [basic.lookup.argdep]/2). The file-scope f and the one the unnamed enumeration's namespace adds
// are equally good; clang++ refuses the call.
#include <metal_stdlib>
using namespace metal;
namespace N { enum { a = 1 }; uint f(int x) { return 4u; } }
uint f(int x) { return 2u; }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = f(N::a); }

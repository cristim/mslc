// EXPECT: error no matching function for call to "h"
// An auto-returning helper called from a later default argument uses its own declaration order, not the default's.
#include <metal_stdlib>
using namespace metal;
namespace N { float h(float a, float b); }
namespace M { float h(int a, int b, int c); }
using N::h;
using M::h;
auto auto_fn(float x) { return h(x); }
namespace N { float h(float a, float b = 2.0f) { return a + b; } }
namespace M { float h(int a, int b, int c) { return float(a + b + c); } }
float g(float x = auto_fn(1.5f)) { return x; }
kernel void k(device float* r [[buffer(0)]]) { r[0] = g(); }

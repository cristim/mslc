// EXPECT: error a pointer argument other than a local array
// MSL 4.3: &c of a constant reference is a constant pointer, so it does not pick the thread overload.
#include <metal_stdlib>
using namespace metal;
struct S { float a; float b; };
float g(constant S* p) { return 1; }
float g(const thread S* p) { return 2; }
float f(constant S& c) { return g(&c); }
kernel void k(device float* o [[buffer(0)]], constant S& c [[buffer(1)]]) { o[0] = f(c); }

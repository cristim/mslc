// EXPECT: error takes or returns an atomic_bool by value
// MSL 2.6: atomics are not copyable, so there is no atomic_bool value.
#include <metal_stdlib>
using namespace metal;
atomic_bool f(int i) { return i; }
kernel void k(device uint* o [[buffer(0)]], constant int& i [[buffer(1)]]) { o[0] = f(i); }

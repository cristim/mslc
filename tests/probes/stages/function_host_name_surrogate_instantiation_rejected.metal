// EXPECT: error [[host_name]] needs a string of UTF-8 with no NUL character
// MSL 4.1 section 5.1.11: an encoded surrogate on the instantiation path.
#include <metal_stdlib>
using namespace metal;
template <typename T> kernel void k(device T* d [[buffer(0)]]) { d[0] = T(1); }
template [[host_name("í €")]] kernel void k(device int*);

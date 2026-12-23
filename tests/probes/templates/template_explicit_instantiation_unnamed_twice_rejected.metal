// EXPECT: error two entry points are named "bar"
// MSL 4.1 sections 5.1.10 and 5.1.11: specializations without [[host_name]] share the template's name.
#include <metal_stdlib>
using namespace metal;
template <typename T> kernel void bar(device T* x [[buffer(0)]]) { x[0] = T(1); }
template kernel void bar(device int*);
template kernel void bar(device float*);

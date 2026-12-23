// EXPECT: error "later" is not an integer constant this source declares before this one
// MSL 5.8.1.4, issue #528: a template looks a name up where it is declared, so a constant after it is not found.
#include <metal_stdlib>
using namespace metal;
constant int a [[function_constant(0)]];
template<typename T> kernel void k(device T *o [[buffer(later)]]) { o[0] = T(1); }
constant int later = a + 1;
template [[host_name("kf")]] kernel void k<float>(device float *o);

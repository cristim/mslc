// EXPECT: uint built-ins stay uint (OpISub %uint) and Int16 is not declared
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* o [[buffer(0)]], device float* f [[buffer(1)]], device half* h [[buffer(2)]], uint l [[thread_index_in_threadgroup]], uint q [[thread_index_in_quadgroup]], uint s [[thread_index_in_simdgroup]]) {
o[0]=int((l - 5) / 2); o[1]=int((q - 5) / 2); o[2]=int(s - 5);
}

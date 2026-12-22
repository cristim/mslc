// EXPECT: reports whether unused ushort built-ins pull in Int16 (they did not before)
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* o [[buffer(0)]], device float* f [[buffer(1)]], device half* h [[buffer(2)]], ushort l [[thread_index_in_threadgroup]], ushort s [[thread_index_in_simdgroup]], ushort q [[thread_index_in_quadgroup]]) {
o[0]=1;
}

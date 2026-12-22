// EXPECT: 16-bit wrap: stores through a reference, ++, -= on the one ushort variable; reads see them; nothing stores to an Input
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* o [[buffer(0)]], device float* f [[buffer(1)]], device half* h [[buffer(2)]], ushort l [[thread_index_in_threadgroup]], ushort q [[thread_index_in_quadgroup]]) {
thread ushort& r = l; r -= 1; l++; l = l - 2; o[0] = l; q += 3; o[1] = q - 9; { int l = 3; o[2] = l - 5; } o[3] = l - 1;
}

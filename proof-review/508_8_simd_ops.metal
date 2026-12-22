// EXPECT: valid; simd_sum and shuffle of a ushort built-in match those of a ushort local; lane argument widened to uint
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* o [[buffer(0)]], device float* f [[buffer(1)]], device half* h [[buffer(2)]], ushort l [[thread_index_in_simdgroup]]) {
ushort x = l; o[0]=simd_sum(l)-100; o[1]=simd_sum(x)-100; o[2]=simd_shuffle(5, l); o[3]=popcount(l); o[4]=clz(l); o[5]=max(l, ushort(3))-9; o[6]=as_type<short>(l); switch (l) { case 1: o[7]=1; break; default: break; }
}

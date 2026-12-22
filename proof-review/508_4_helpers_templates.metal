// EXPECT: template T deduces ushort (OpFunctionParameter %ushort), auto and overload see ushort, constant 2 for sizeof
#include <metal_stdlib>
using namespace metal;
template<typename T> static float tk(T x) { return float(x - 5) + sizeof(T); }
static int pick(ushort) { return 1; }
static int pick(uint) { return 2; }
static int pick(int) { return 3; }
kernel void k(device int* o [[buffer(0)]], device float* f [[buffer(1)]], device half* h [[buffer(2)]], ushort l [[thread_index_in_threadgroup]]) {
o[0]=int(tk(l)); o[1]=pick(l); auto z = l; o[2]=sizeof(z); o[3]=pick(z); o[4]=l < 0u ? 1 : 0; o[5]=pick(l + l);
}

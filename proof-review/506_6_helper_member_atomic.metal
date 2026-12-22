// EXPECT: conversions at a call argument, a return, a struct member and an atomic store are all guarded (4)
#include <metal_stdlib>
using namespace metal;
struct S { int i; };
static int take(int x) { return x; }
static int give(float x) { return x; }
kernel void k(device int* o [[buffer(0)]], device float* f [[buffer(1)]], device half* h [[buffer(2)]], device atomic_int* a [[buffer(3)]]) {
S s; s.i = f[0]; o[0]=s.i; o[1]=take(f[1]); o[2]=give(f[2]); atomic_store_explicit(a, f[3], memory_order_relaxed);
}

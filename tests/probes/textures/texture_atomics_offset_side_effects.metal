// EXPECT: valid
// DISASM: OpAtomicSMax %int
// DISASM: OpAtomicCompareExchange %int
// Run-time offsets and layers that are calls with side effects.
#include <metal_stdlib>
using namespace metal;
int2 next(device int* n) { n[0] += 1; return int2(n[0]); }
kernel void k(texture2d_array<int, access::read_write> t [[texture(0)]], device int* n [[buffer(0)]], device int* o [[buffer(1)]])
{ int4 e = int4(3);
  o[0] = t.atomic_fetch_max(next(n), uint(next(n).x), next(n), next(n).x).x;
  o[1] = t.atomic_compare_exchange_weak(next(n), 1u, next(n), &e, next(n).x) ? 1 : e.x; }

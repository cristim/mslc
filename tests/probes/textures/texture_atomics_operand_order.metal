// EXPECT: valid
// atomic_fetch_add evaluates its coordinate and then its value, atomic_store its value first, as write does.
// DISASM-MATCH: OpFunctionCall %v2uint .*OpFunctionCall %uint .*OpAtomicIAdd .*OpFunctionCall %uint .*OpFunctionCall %v2uint .*OpAtomicStore
#include <metal_stdlib>
using namespace metal;
uint2 place(device uint* n) { n[0] += 1u; return uint2(n[0] & 3u); }
uint value(device uint* n) { n[0] += 1u; return n[0]; }
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint* n [[buffer(0)]]) {
  t.atomic_fetch_add(place(n), value(n));
  t.atomic_store(value(n), place(n));
}

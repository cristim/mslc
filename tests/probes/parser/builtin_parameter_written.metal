// EXPECT: valid
// A builtin parameter is an ordinary variable of the entry point that starts as the builtin's value, so the body
// may assign it, step it and bind a reference to it ([dcl.fct]). With one threadgroup of 64, thread i writes
// 5 + 100 * (i + 1) + 10000 to out[i].
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]], uint2 g [[thread_position_in_grid]], ushort l [[thread_index_in_threadgroup]], uint2 i [[threadgroup_position_in_grid]]) {
  uint v = i.x; g.y += 5; l++; thread uint& r = v; r *= 2; ++v;
  out[g.x] = float(g.y) + float(l) * 100.0f + float(v) * 10000.0f;
}

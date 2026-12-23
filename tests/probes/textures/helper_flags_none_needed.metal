// EXPECT: valid
// cristim/mslc#514: a helper that neither writes a colour texture nor tests one for null keeps its parameters,
// whether it reads a read_write one or writes an integer one.
// DISASM: OpFunctionCall
// DISASM-NOT: OpFunctionParameter %uint
#include <metal_stdlib>
using namespace metal;
float get(texture2d<float, access::read_write> t, uint2 p) { return t.read(p).x; }
void put(texture2d<uint, access::write> t, uint2 p) { t.write(uint4(1), p); }
kernel void k(texture2d<float, access::read_write> a [[texture(0)]], texture2d<uint, access::write> b [[texture(1)]],
              device float* o [[buffer(0)]], uint2 p [[thread_position_in_grid]]) {
  o[0] = get(a, p);
  put(b, p);
}

// EXPECT: valid
// MSL 2.12.1.3, C++17 [over.match]: functions that differ only in the referenced array's length overload, and the argument's
// length chooses (Apple stores 3 for a uint[3]).
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpFunction %uint None
// DISASM: OpConstant %int 33
// DISASM-NOT: OpConstant %int 22
#include <metal_stdlib>
using namespace metal;
static uint h(thread uint (&a)[2]) { return 22; }
static uint h(thread uint (&a)[3]) { return 33; }
kernel void k(device uint *o [[buffer(0)]]) { uint x[3] = { 0, 0, 0 }; o[0] = h(x); }

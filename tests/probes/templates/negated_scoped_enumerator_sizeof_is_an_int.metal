// EXPECT: valid
// Refs #565. A minus written before an enumerator promotes it, so the size is an int's, not the enum's.
// DISASM: OpConstant %ulong 4
// DISASM-NOT: OpConstant %ulong 2
#include <metal_stdlib>
using namespace metal;
enum class C : ushort { y = 2 };
kernel void k(device uint *o [[buffer(0)]]) { o[0] = uint(sizeof(-C::y)); }

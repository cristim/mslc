// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpAccessChain %_ptr_PhysicalStorageBuffer_float %[0-9]+ %uint_2(_[0-9]+)?
// DISASM-MATCH-CAPTURED: OpStore $1 %float_7 Aligned
// auto& binds the members of the original, in declaration order ([dcl.struct.bind]): the write to the third
// name stores into the third member of the buffer's element (MSL 1.5, C++17).
#include <metal_stdlib>
using namespace metal;
struct S { float a; float b; float c; };
kernel void structured_binding_reference_members(device S *s [[buffer(0)]])
{
    device auto& [x, y, z] = s[0];
    z = 7.0;
}

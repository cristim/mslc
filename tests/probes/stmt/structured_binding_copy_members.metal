// EXPECT: valid
// DISASM-NO-MATCH: OpStore %[0-9]+ %float_7 Aligned
// DISASM-MATCH: OpStore %[0-9]+ %float_7(_[0-9]+)?[^_0-9a-zA-Z]
// auto binds the members of a copy: a write through a name stays in the thread's own memory and never reaches
// the buffer the copy came from ([dcl.struct.bind]).
#include <metal_stdlib>
using namespace metal;
struct S { float a; float b; float c; };
kernel void structured_binding_copy_members(device S *s [[buffer(0)]], device float *o [[buffer(1)]])
{
    auto [x, y, z] = s[0];
    z = 7.0;
    o[0] = z + y + x;
}

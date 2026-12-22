// EXPECT: valid
// C++17 [conv.bool], [expr.eq]: a device pointer member tested, compared and set to nullptr.
// DISASM-MATCH: OpINotEqual %bool %[0-9]+ %ulong_0(_[0-9]+)?
// DISASM-MATCH: OpConvertUToPtr %_ptr_PhysicalStorageBuffer_uint %ulong_0(_[0-9]+)?
struct S { device uint *p; };
kernel void null_pointer_struct_member(device S *s [[buffer(0)]], device uint *o [[buffer(1)]])
{
    if (s[0].p) o[0] = s[0].p[0];
    o[1] = s[0].p != nullptr;
    s[1].p = nullptr;
}

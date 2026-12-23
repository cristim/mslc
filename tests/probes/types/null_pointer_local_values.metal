// EXPECT: valid
// C++17 [conv.ptr]: a null pointer constant initialises and is assigned to a pointer local, address 0.
// DISASM-MATCH: OpConvertUToPtr %_ptr_PhysicalStorageBuffer_uint %ulong_0(_[0-9]+)?
// DISASM-MATCH: OpINotEqual %bool %[0-9]+ %ulong_0(_[0-9]+)?
kernel void null_pointer_local_values(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    constant uint *p = nullptr;
    constant uint *q{nullptr};
    constant uint *r = {};
    if (g > 1) p = c;
    if (!p) o[g] = 2;
    if (q || r) o[g] = 3;
}

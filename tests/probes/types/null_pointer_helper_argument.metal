// EXPECT: valid
// C++17 [conv.ptr]: nullptr passed for a helper's pointer parameter is address 0, tested in the helper.
// DISASM-MATCH: OpConvertUToPtr %_ptr_PhysicalStorageBuffer_uint %ulong_0(_[0-9]+)?
// DISASM-MATCH: OpINotEqual %bool %[0-9]+ %ulong_0(_[0-9]+)?
uint h(constant uint *p) { return p ? p[0] : 7u; }
kernel void null_pointer_helper_argument(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    o[g] = h(nullptr) + h(c) + h(0);
}

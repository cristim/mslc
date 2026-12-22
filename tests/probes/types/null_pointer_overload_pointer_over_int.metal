// EXPECT: valid
// C++17 [conv.ptr]: nullptr_t converts to a pointer and not to an int, so the pointer overload is called.
// DISASM-MATCH: OpConvertUToPtr %_ptr_PhysicalStorageBuffer_uint %ulong_0(_[0-9]+)?
uint h(constant uint *p) { return p ? p[0] : 7u; }
uint h(uint x) { return x; }
kernel void null_pointer_overload_pointer_over_int(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    o[g] = h(nullptr) + h(c) + h(g);
}

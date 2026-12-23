// EXPECT: valid
// C++17 [expr.eq]: a pointer that names a variable is never null, so p != nullptr is true without an address
// being taken.
// DISASM-MATCH: OpBranchConditional %true(_[0-9]+)?
// DISASM-NOT: OpConvertPtrToU
kernel void pointer_local_thread_null_compare(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float a[4] = { 1, 2, 3, 4 };
    thread float* p = a;
    out[i] = p != nullptr ? *p : 0.0f;
}

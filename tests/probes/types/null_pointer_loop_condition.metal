// EXPECT: valid
// C++17 [stmt.while], [stmt.for]: a pointer local as the condition of a loop.
// DISASM-MATCH: OpINotEqual %bool %[0-9]+ %ulong_0(_[0-9]+)?
// DISASM-MATCH: OpConvertUToPtr %_ptr_PhysicalStorageBuffer_uint %ulong_0(_[0-9]+)?
// DISASM: OpLoopMerge
kernel void null_pointer_loop_condition(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    constant uint *p = c;
    while (p) { o[g] += p[0]; p = nullptr; }
    for (p = c; p; p = 0) o[g] += 1;
}

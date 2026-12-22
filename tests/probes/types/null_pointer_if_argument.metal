// EXPECT: valid
// C++17 [conv.bool], MSL 4: a buffer pointer as a condition compares its address with 0.
// DISASM-MATCH: OpINotEqual %bool %[0-9]+ %ulong_0(_[0-9]+)?
kernel void null_pointer_if_argument(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    if (c) o[g] = 1;
}

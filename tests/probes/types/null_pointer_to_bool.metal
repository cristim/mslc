// EXPECT: valid
// C++17 [conv.bool]: bool(p), static_cast<bool>(p) and bool b = p are the address compared with 0.
// DISASM-MATCH: OpINotEqual %bool %[0-9]+ %ulong_0(_[0-9]+)?
// DISASM-NOT: OpConvertUToF
kernel void null_pointer_to_bool(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    bool b = c;
    o[g] = uint(b) + uint(bool(c)) + uint(static_cast<bool>(o));
}

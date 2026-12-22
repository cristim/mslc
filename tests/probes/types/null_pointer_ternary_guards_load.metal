// EXPECT: valid
// C++17 [expr.cond]: c ? c[0] : 1 tests the address, and the load stays in the chosen arm.
// DISASM-MATCH: OpINotEqual %bool %[0-9]+ %ulong_0(_[0-9]+)?
// DISASM-MATCH: OpBranchConditional [^@]*OpLoad %uint %[0-9]+ Aligned 4[^@]*OpPhi %uint
// DISASM-NO-MATCH: OpLoad %uint %[0-9]+ Aligned 4[^@]*OpBranchConditional
kernel void null_pointer_ternary_guards_load(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]])
{
    o[g] = c ? c[0] : 1;
}

// EXPECT: error redefinition of "x" in the same scope
//
// Apple: "redefinition of 'x'". The variable of a condition is in the scope of the outermost block of each branch,
// here the else branch; a block nested in it may hide the name (condition_declaration).
kernel void condition_declaration_redefined_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    if (int x = 3) { out[i] = x; } else { int x = 4; out[i] = x; }
}

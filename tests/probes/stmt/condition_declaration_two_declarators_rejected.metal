// EXPECT: error expected an expression or the declaration of one variable
//
// Apple: "expected ')'". A condition declares one variable; an init-statement may declare several.
kernel void condition_declaration_two_declarators_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    if (int x = 3, y = 4) { out[i] = x; }
}

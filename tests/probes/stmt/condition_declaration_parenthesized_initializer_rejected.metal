// EXPECT: error the variable "x" declared in a condition needs an initialiser written with = or braces
//
// Apple: "variable declaration in condition cannot have a parenthesized initializer".
kernel void condition_declaration_parenthesized_initializer_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    if (int x(3)) { out[i] = x; }
}

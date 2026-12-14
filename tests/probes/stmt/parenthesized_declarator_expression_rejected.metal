// EXPECT: error expected a variable name
//
// "float(a) + 1;" starts an expression, not a declaration: what follows the parentheses does not close a
// declarator, so it keeps the "expected a variable name" error. Apple accepts it as an expression statement with
// a warning ("expression result unused"); mslc is deliberately stricter and refuses a statement that starts with
// a type name and is not a declaration.
kernel void parenthesized_declarator_expression_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float a = 1.0f;
    float(a) + 1;
    out[i] = a;
}

// EXPECT: valid
// DISASM: OpStore
// "float(a) + 1;" is an expression statement, a cast, since what follows the parentheses does not close a
// declarator. Apple accepts each of these with the warning "expression result unused", also as a for initialiser.
float twice(float x) { return x * 2; }
kernel void parenthesized_cast_expression_statement(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float a = 1.0f;
    float2 b = float2(2);
    float(a) + 1;
    float2(b).x;
    float(a) * 2, out[i] = 3;
    float(a) == 2 ? twice(1) : twice(2);
    for (float(a) + 1; a < 3; a += 1) { out[i] += a; }
}

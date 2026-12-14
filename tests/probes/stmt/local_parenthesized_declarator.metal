// EXPECT: valid
//
// A declarator in parentheses, "float(a);", declares a. Apple accepts it with or without an initialiser,
// in a list of declarators and nested.
kernel void local_parenthesized_declarator(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float(a);
    a = 1.0f;
    float(b) = 2.0f, (c) = 3.0f;
    float((d)) = 4.0f;
    float(e)[2] = { 5.0f, 6.0f };
    out[i] = a + b + c + d + e[1];
}

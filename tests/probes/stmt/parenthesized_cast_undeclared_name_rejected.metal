// EXPECT: error "a" is not a parameter, local, constant or builtin mslc knows about
//
// Apple: "use of undeclared identifier 'a'". "float(a) + 1;" is an expression, so it does not declare a.
kernel void parenthesized_cast_undeclared_name_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float(a) + 1;
    out[i] = 1;
}

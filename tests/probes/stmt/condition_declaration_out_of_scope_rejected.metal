// EXPECT: error "x" is not a parameter, local, constant or builtin mslc knows about
//
// Apple: "use of undeclared identifier 'x'". The variable of a condition ends with its statement.
kernel void condition_declaration_out_of_scope_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    if (int x = 3) { out[i] = x; }
    out[i] = x;
}

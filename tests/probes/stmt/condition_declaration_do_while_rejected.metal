// EXPECT: error expected '(' after type "int"
//
// Apple: "expected '(' for function-style cast or type construction". The condition of a do-while is an expression.
kernel void condition_declaration_do_while_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    do { out[i] += 1; } while (int x = 0);
}

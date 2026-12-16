// EXPECT: error after a while condition
//
// Apple: "expected ')'". Only an if and a switch take an init-statement.
kernel void condition_init_statement_while_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    while (int x = 3; x) { break; }
    out[i] = 1;
}

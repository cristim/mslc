// EXPECT: valid
//
// An elaborated struct type as the return type and parameter type of a function, and under a qualifier at file scope.
// Apple accepts it.
struct F { float a; };
struct F make(struct F p) { struct F r; r.a = p.a + 1.0f; return r; }
constant struct F kC = { 1.0f };
static struct F pass(struct F p) { return p; }
kernel void elaborated_struct_function_return(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = make(pass(kC)).a;
}

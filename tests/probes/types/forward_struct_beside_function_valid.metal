// EXPECT: valid
//
// The counterpart of forward_struct_then_class_template_rejected: a function and a constant may share the name of
// a struct that is declared and defined later, as they may share a defined struct's. Apple accepts it.
struct Fwd;
float Fwd(float x) { return x + 1.0f; }
struct Fwd { float a; };
kernel void forward_struct_beside_function_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    struct Fwd f;
    f.a = 1.0f;
    out[i] = Fwd(f.a);
}

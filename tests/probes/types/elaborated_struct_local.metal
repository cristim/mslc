// EXPECT: valid
//
// "struct S s;" as a local and as a for initialiser, without alignas. Apple accepts them.
struct S { float a; };
kernel void elaborated_struct_local(device float *out [[buffer(0)]], device S *in [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    struct S s;
    s.a = in[i].a;
    struct S t = s;
    out[i] = t.a;
}

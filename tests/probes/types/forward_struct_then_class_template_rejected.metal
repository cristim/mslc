// EXPECT: error redefinition of "Fwd" as different kind of symbol
//
// Apple: "redefinition of 'Fwd' as different kind of symbol".
struct Fwd;
template <typename T> struct Fwd { T a; };
kernel void forward_struct_then_class_template_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}

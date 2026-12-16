// EXPECT: error redefinition of "F" as different kind of symbol: declared as class template and again as struct
//
// Apple: "redefinition of 'F' as different kind of symbol".
template <typename T> struct F { T a; };
struct F;
kernel void forward_struct_after_class_template_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}

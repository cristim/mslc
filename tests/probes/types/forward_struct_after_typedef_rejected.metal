// EXPECT: error redefinition of "F" as different kind of symbol: declared as typedef and again as struct
//
// Apple: "definition of type 'F' conflicts with typedef of the same name".
typedef int F;
struct F;
kernel void forward_struct_after_typedef_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}

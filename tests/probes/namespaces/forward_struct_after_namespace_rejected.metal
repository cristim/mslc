// EXPECT: error redefinition of "F" as different kind of symbol: declared as namespace and again as struct
//
// Apple: "redefinition of 'F' as different kind of symbol".
namespace F { }
struct F;
kernel void forward_struct_after_namespace_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}

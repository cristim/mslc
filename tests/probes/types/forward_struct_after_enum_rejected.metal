// EXPECT: error redefinition of "F" as different kind of symbol: declared as enum and again as struct
//
// Apple: "use of 'F' with tag type that does not match previous declaration".
enum F { First };
struct F;
kernel void forward_struct_after_enum_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}

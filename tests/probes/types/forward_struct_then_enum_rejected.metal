// EXPECT: error redefinition of "Fwd" as different kind of symbol
//
// Apple: "use of 'Fwd' with tag type that does not match previous declaration".
struct Fwd;
enum Fwd { First };
kernel void forward_struct_then_enum_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}

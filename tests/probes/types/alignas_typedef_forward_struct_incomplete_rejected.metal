// EXPECT: error alignas of the incomplete type
//
// alignas of the typedef name before the struct is defined is refused. Apple: "invalid application of 'alignof'
// to an incomplete type 'Fwd_t' (aka 'Fwd')".
typedef struct Fwd Fwd_t;
struct alignas(Fwd_t) S { char c; };
struct Fwd { float a; };
kernel void alignas_typedef_forward_struct_incomplete_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}

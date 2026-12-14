// EXPECT: valid
//
// The typedef of a forward-declared struct is usable as a type once the struct is defined: a local, sizeof,
// and a pointer parameter. Apple accepts it.
typedef struct Fwd Fwd_t;
struct Fwd { float a; };
static_assert(sizeof(Fwd_t) == 4, "sizeof");
kernel void typedef_forward_struct_use_valid(device float *out [[buffer(0)]], device Fwd_t *p [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    Fwd_t x = p[0];
    out[i] = x.a;
}

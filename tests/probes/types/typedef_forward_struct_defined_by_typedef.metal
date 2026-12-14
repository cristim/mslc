// EXPECT: valid
//
// The struct a pending typedef waits for may be defined by another typedef, "typedef struct Fwd {...} Y;". Apple
// accepts it.
typedef struct Fwd X;
typedef struct Fwd { float a; } Y;
static_assert(sizeof(X) == 4 && sizeof(Y) == 4, "defined by typedef");
kernel void typedef_forward_struct_defined_by_typedef(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}

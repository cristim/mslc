// EXPECT: valid
//
// A typedef of a typedef that waits for its struct waits for the same struct. Apple accepts it.
typedef struct Fwd A;
typedef A B;
struct Fwd { float a; };
static_assert(sizeof(A) == 4 && sizeof(B) == 4, "chain");
kernel void typedef_forward_struct_chain(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}

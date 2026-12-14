// EXPECT: valid
//
// "using B = A;" where A is a typedef or a declared-only struct that waits for its definition, also in a
// namespace, names the struct once it is defined. Apple accepts it.
typedef struct Fwd A;
using B = A;
struct Fwd { float a; };
struct G;
using H = G;
struct G { float a; };
namespace N { struct M; using U = M; struct M { float a; }; }
static_assert(sizeof(B) == 4 && sizeof(H) == 4 && sizeof(N::U) == 4, "alias");
kernel void typedef_forward_struct_using_alias(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}

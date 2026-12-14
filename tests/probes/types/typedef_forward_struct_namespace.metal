// EXPECT: valid
//
// A typedef of a struct that is defined later, in a namespace, is found as N::Fwd_t, also when the definition is in
// a second block of the namespace. Apple accepts it.
namespace N { typedef struct Fwd Fwd_t; struct Fwd { float a; }; }
namespace M { typedef struct G G_t; }
namespace M { struct G { float a; }; }
static_assert(sizeof(N::Fwd_t) == 4 && sizeof(M::G_t) == 4, "namespaced");
kernel void typedef_forward_struct_namespace(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}

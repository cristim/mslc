// EXPECT: valid
//
// "using B = struct Tag;" before Tag is defined declares Tag, as "typedef struct Tag B;" does; B is complete once
// Tag is. In a namespace the tag is the namespace's own unless an outer one is already declared. Apple accepts
// each, with these sizes.
#include <metal_stdlib>
using namespace metal;
using B = struct Later;
using C = B;
struct alignas(16) Later { float a; };
struct Outer;
namespace N {
using O = struct Outer;
using I = struct Inner;
}
struct Outer { float a; };
struct Inner { float a; };
namespace N { struct Inner { float x; float y; }; }
static_assert(sizeof(B) == 16 && alignof(C) == 16, "Later, through both aliases");
static_assert(sizeof(N::O) == 4 && sizeof(N::I) == 8, "the declared outer struct, and the namespace's own");
kernel void using_alias_of_struct_keyword_forward(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    B b;
    b.a = 1.0f;
    N::I n;
    n.y = 2.0f;
    out[i] = b.a + n.y;
}

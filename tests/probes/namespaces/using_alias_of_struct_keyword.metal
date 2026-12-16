// EXPECT: valid
//
// "using T = struct S;" is "using T = S;", at file scope, in a namespace, in a struct and in a function, and
// "enum E" likewise. Apple accepts each.
#include <metal_stdlib>
using namespace metal;
struct S { float a; float b; };
enum E { First, Second };
using T = struct S;
using C = const struct S;
using Pair = struct S[2];
using F = enum E;
namespace N { struct S { float x; }; using T = struct S; }
struct G { using Inner = struct S; Inner s; };
static_assert(sizeof(T) == 8 && sizeof(N::T) == 4 && sizeof(G::Inner) == 8 && sizeof(Pair) == 16, "the nearest S");
kernel void using_alias_of_struct_keyword(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    using L = struct S;
    L l;
    l.a = 1.0f;
    T t;
    t.b = 2.0f;
    C c = {3.0f, 4.0f};
    G g;
    g.s.a = 5.0f;
    F f = Second;
    out[i] = l.a + t.b + c.b + g.s.a + float(f);
}

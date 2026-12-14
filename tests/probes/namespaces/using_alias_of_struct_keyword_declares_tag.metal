// EXPECT: valid
//
// "using B = struct Later;" declares the tag Later itself: a plain alias of it waits for the definition too, a
// pointer to it is a field, and a function or a constant may share its name. Apple accepts each, with these sizes.
#include <metal_stdlib>
using namespace metal;
using B = struct Later;
using C = Later;
struct Holder { device Later *p; float a; };
float Later(float x) { return x; }
struct Later { float a; float b; };
static_assert(sizeof(B) == 8 && sizeof(C) == 8, "both aliases are the struct");
kernel void using_alias_of_struct_keyword_declares_tag(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    C c;
    c.b = 1.0f;
    out[i] = Later(c.b);
}

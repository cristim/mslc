// EXPECT: error binds a reference to what a call returns by reference, and mslc has no address for it
//
// An operator[] that returns a const reference gives mslc no address.
#include <metal_stdlib>
using namespace metal;
struct P { uint a; uint b; };
struct A { P x[2]; thread const P& operator[](int i) const thread { return x[i]; } };
kernel void structured_binding_const_operator_rejected(device uint *o [[buffer(0)]])
{
    A a = { { { o[0], 2u }, { 3u, 4u } } }; const thread auto& [p, q] = a[0]; a.x[0].a = 9u; o[1] = p + q;
}

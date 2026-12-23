// EXPECT: error binds a reference to what a call returns by reference, and mslc has no address for it
//
// A member of what a call returns by reference.
#include <metal_stdlib>
using namespace metal;
struct P { uint a; uint b; };
struct Q { P p; };
thread Q& pick(thread Q& q){ return q; }
kernel void structured_binding_call_reference_member_rejected(device uint *o [[buffer(0)]])
{
    Q q = { { o[0], 2u } }; const thread auto& [a, b] = pick(q).p; q.p.a = 9u; o[1] = a + b;
}

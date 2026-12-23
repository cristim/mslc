// EXPECT: valid
// Helpers defined after their caller, prototypes with other parameter names, a default argument after the struct.
#include <metal_stdlib>
using namespace metal;
struct In { const device float* q; };
struct S { In in; device float* p; };
static void outer(S s, uint i, float d = 2);
static float leaf(In a, uint i);
kernel void k(S s, uint g [[thread_position_in_grid]]) { outer(s, g); }
static void outer(S t, uint i, float d) { t.p[i] = leaf(t.in, i) * d; }
static float leaf(In b, uint i) { return b.q[i]; }

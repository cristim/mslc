// EXPECT: error a call in "other" passes it something other than a by-value struct parameter
// mslc limit: a helper is flattened only if every call to it can be, in functions nothing calls too.
#include <metal_stdlib>
using namespace metal;
struct S { device float* p; };

static float first(S s) { return s.p[0]; }
static float other(device float* q) { S local; local.p = q; return first(local); }

kernel void k(S s, device float* o [[buffer(1)]])
{
	o[0] = first(s);
}

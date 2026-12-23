// EXPECT: error the result of a call that returns a reference
// Refs cristim/mslc#548: a reference result is a copy in mslc, so a second call would write the copy.
#include <metal_stdlib>
using namespace metal;
struct C { uint v; template <typename T> thread C &add(T x) thread { v += uint(x); return *this; } };
kernel void k(device uint *o [[buffer(0)]])
{ C c = { 1 }; c.add(2).add(3); o[0] = c.v; }

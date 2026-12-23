// EXPECT: error no matching function for call to "add"
// Refs cristim/mslc#548: a member template that is not const cannot be called on a const object.
#include <metal_stdlib>
using namespace metal;
struct C { uint v; template <typename T> void add(T x) { v += uint(x); } };
kernel void k(device uint *o [[buffer(0)]])
{ const C c = { 1 }; c.add(2); o[0] = c.v; }

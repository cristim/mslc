// EXPECT: error cannot store through "this"
// Refs cristim/mslc#548: a const member template cannot write a member; mslc took this and dropped the write.
#include <metal_stdlib>
using namespace metal;
struct C { uint v; template <typename T> void add(T x) const { v += uint(x); } };
kernel void k(device uint *o [[buffer(0)]])
{ C c = { 1 }; c.add(2); o[0] = c.v; }

// EXPECT: error is called on an object in device, constant or threadgroup memory
// Refs cristim/mslc#548: as for a member function, the object of a member template is in the thread space.
#include <metal_stdlib>
using namespace metal;
struct C { uint v; template <typename T> void add(T x) { v += uint(x); } };
kernel void k(device C *o [[buffer(0)]])
{ o[0].add(2); }

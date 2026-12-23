// EXPECT: error handed to a helper function that calls is_null_texture on it
// cristim/mslc#514: an argument buffer member has no flag bit to test, however many helpers lie between.
#include <metal_stdlib>
using namespace metal;
struct A { texture2d<float> t [[id(0)]]; };
bool inner(texture2d<float> t) { return is_null_texture(t); }
bool outer(texture2d<float> t) { return inner(t); }
kernel void k(constant A& a [[buffer(0)]], device float* o [[buffer(1)]]) { o[0] = outer(a.t); }

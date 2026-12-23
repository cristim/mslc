// EXPECT: error has [[id]] members and is nested
#include <metal_stdlib>
using namespace metal;
struct Inner { float x [[id(3)]]; };
struct Outer { Inner inner; };
struct R { texture2d<float> a; Outer outer; };
kernel void k(constant R& r [[buffer(0)]], device float* o [[buffer(1)]]) { o[0] = r.outer.inner.x; }

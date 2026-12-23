// EXPECT: valid
// [[id]] inside a nested struct counts from the id of the member that holds it (2.13): outer is 1, so inner is 1
// and its x is 4. The float is after the handle at 0.
// REFLECT: { "name": "outer.inner.x", "kind": "Data", "id": 4, "array_length": 1, "offset": 8, "size": 4, "type": "float" }
#include <metal_stdlib>
using namespace metal;
struct Inner { float x [[id(3)]]; };
struct Outer { Inner inner; };
struct R { texture2d<float> a; Outer outer; };
kernel void k(constant R& r [[buffer(0)]], device float* o [[buffer(1)]]) { o[0] = r.outer.inner.x; }

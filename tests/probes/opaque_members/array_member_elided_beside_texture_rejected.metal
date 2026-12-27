// EXPECT: error brace elision into the array member list
// The texture is no value for list[1], and last is not the value after it.
#include <metal_stdlib>
using namespace metal;
struct S { float list[2]; texture2d<float> tex; float last; };
kernel void k(device float* o [[buffer(0)]], texture2d<float> tex [[texture(0)]]) {
	S s{o[1], tex, o[3]};
	o[0] = s.list[1] + s.last;
}

// EXPECT: error "uniform" is not a parameter, local, constant or builtin
// uniform<MyStruct> is rejected by Apple, so it is not read as MyStruct.
#include <metal_stdlib>
using namespace metal;
struct S { int v; };
kernel void uniform_user_struct_rejected(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	uniform<S> s;
	out[i] = 0;
}

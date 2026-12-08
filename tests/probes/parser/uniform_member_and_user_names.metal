// EXPECT: valid
// A member named uniform and a user make_uniform are the user's, not the library's.
#include <metal_stdlib>
struct S { int uniform; };
int make_uniform(int x) { return x + 100; }
kernel void uniform_member_and_user_names(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	S s;
	s.uniform = int(i);
	out[i] = make_uniform(s.uniform);
}

// EXPECT: error the braced list of "a" reads it
// C++ reads the new a; the outer one must not be read.
kernel void self_list_array_shadowed_rejected(device uint *o [[buffer(0)]]) {
	uint x = o[0];
	uint a[2] = { 7u, 8u }; { uint a[2] = { x, a[0] }; o[1] = a[1]; } o[2] = a[0];
}

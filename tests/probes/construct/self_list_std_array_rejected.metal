// EXPECT: error the braced list of "a" reads it
// The same for array<T, N>.
kernel void self_list_std_array_rejected(device uint *o [[buffer(0)]]) {
	uint x = o[0];
	array<uint, 2> a = { x, a[0] + 1u }; o[1] = a[1];
}

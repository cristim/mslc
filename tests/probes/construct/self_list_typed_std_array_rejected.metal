// EXPECT: error the braced list of "a" reads it
// Typed array<T, N> braced list reading itself.
kernel void self_list_typed_std_array_rejected(device uint *o [[buffer(0)]]) {
	uint x = o[0];
	array<uint, 2> a = array<uint, 2>{ x, a[0] + 1u }; o[1] = a[1];
}

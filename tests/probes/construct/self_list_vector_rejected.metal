// EXPECT: error the braced list of "v" reads it
// A vector component read in the vector's own list.
kernel void self_list_vector_rejected(device uint *o [[buffer(0)]]) {
	uint x = o[0];
	uint3 v = { 1u, v.x, x }; o[1] = v.y;
}

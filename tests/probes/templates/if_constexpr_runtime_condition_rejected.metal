// EXPECT: error not a constant expression
// Apple: constexpr if condition is not a constant expression.
kernel void k(device int* o [[buffer(0)]], uint g [[thread_position_in_grid]])
{
	if constexpr (g > 1u) { o[0] = 1; }
}

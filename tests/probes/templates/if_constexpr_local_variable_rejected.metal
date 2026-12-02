// EXPECT: error not a constant expression
// Apple: constexpr if condition is not a constant expression.
kernel void k(device int* o [[buffer(0)]])
{
	int r = 1;
	if constexpr (r > 0) { o[0] = 1; }
}

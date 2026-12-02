// EXPECT: error undeclared_name
// Outside a template the discarded branch is still checked (Apple: use of undeclared identifier).
kernel void k(device int* o [[buffer(0)]])
{
	if constexpr (true) o[0] = 1; else o[0] = undeclared_name;
}

// EXPECT: valid
//
// A computed constant that branches (?:, && and ||), read in for, while and do conditions: it is evaluated at
// the start of the function, so the loop's header holds no branch of its own before OpLoopMerge.
constant float2 v [[function_constant(0)]];
constant int2 n [[function_constant(1)]];
constant float lim = is_function_constant_defined(v) ? v[0] : 3.0f;
constant bool2 g = bool2(n.x > 0 && n.y > 0, n.x > 1 || n.y > 1);
constant float f = g.x ? 4.0f : 2.0f;
constant float f2 = f + 1.0f;
kernel void k(device float* out [[buffer(0)]]) {
	float s = 0;
	for (float i = 0; i < lim; i += 1.0f) { s += i; }
	while (s < f2) { s += 1.0f; }
	do { s += 1.0f; } while (s < lim);
	out[0] = s;
}

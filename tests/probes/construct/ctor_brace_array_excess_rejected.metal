// EXPECT: error excess elements in array initializer
// C++17 [dcl.init.aggr]/7: three values for two elements.
struct S { uint c[2]; S(uint x) : c{x, x, x} {} };
kernel void ctor_brace_array_excess_rejected(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = s.c[1];
}

// EXPECT: error the braced list of "s" reads it
// "s()" calls the object being initialised.
struct S { uint a; uint b; uint operator()() thread const { return a; } };
kernel void self_list_call_operator_rejected(device uint *o [[buffer(0)]]) {
	uint x = o[0];
	S s = { x, s() }; o[1] = s.b;
}

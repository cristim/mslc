// EXPECT: valid
// DISASM: OpStore
// A list that reads other variables, and a single value, stay lowered.
struct P { uint a; uint b; };
kernel void self_list_other_reads_valid(device uint *o [[buffer(0)]]) {
	P q = { o[0], 2u };
	P p = { q.a, q.b + 1u };
	uint s = { s };
	o[1] = p.b + s;
}

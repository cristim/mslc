// EXPECT: valid
// DISASM: OpFunctionCall
// Reading an earlier other member is a read of a stored value; clang++ -std=c++17 gives 3 4 3 7.
struct P { uint x; uint y; };
struct S { uint b; uint a[2]; P p; S(uint x) : b(x), a{b, this->b + 1u}, p{b, a[1] + b} {} };
kernel void ctor_brace_self_other_member(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = s.a[0];
	o[1] = s.a[1];
	o[2] = s.p.x;
	o[3] = s.p.y;
}

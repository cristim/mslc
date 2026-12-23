// EXPECT: valid
// "s.k" and "p->k" name the static member, and the object expression keeps its side effects: the "i++" in
// "a[i++].k" is still an addition.
// DISASM-MATCH: OpStore %[0-9]+ %int_37(_[0-9]+)? Aligned
// DISASM-MATCH: OpIAdd %int %[0-9]+ %int_1(_[0-9]+)?
// DISASM-MATCH: OpTypeArray %float %uint_37(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
struct S {
	static constexpr constant int k = 37;
	float x;
	int viaThis() const { return this->k; }
};
struct Holder { S inner; };
kernel void m(device int* o [[buffer(0)]], device S* p [[buffer(1)]], constant Holder& h [[buffer(2)]]) {
	S s;
	S a[2];
	float sized[s.k];
	sized[0] = 1.0f;
	int i = 0;
	o[0] = s.k;
	o[1] = p->k;
	o[2] = p[0].k;
	o[3] = (*p).k;
	o[4] = h.inner.k;
	o[5] = a[i++].k;
	o[6] = i;
	o[7] = s.viaThis() + int(sized[0]);
	switch (o[8]) {
	case s.k: o[9] = 1; break;
	}
}

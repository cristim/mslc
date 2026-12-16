// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: the operator[] body calls a const member function of the member the copied-in place lies in, also
// after a non-const call on a local copy of it: a const function cannot write the object. Base compiled it;
// Apple GPU: out[0] is 4; also compared in the diffcheck kernel.
struct Sub { float val; float get() const { return val; } void add(float d) { val += d; } };
struct T { Sub sub; float v[4]; thread float& operator[](int i) thread { Sub s = sub; s.add(1.0f); float p = sub.get() + s.get(); return v[int(p) & 3]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_const_member_of_member(device float* out [[buffer(0)]]) { T a = {{2}, {1,2,3,4}}; addTo(a.sub.val, a[1]); out[0] = a.sub.val; }

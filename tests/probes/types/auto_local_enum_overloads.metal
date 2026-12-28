// EXPECT: valid
// DISASM: %int_11
// DISASM-NO-MATCH: %int_22
// An auto of an enum keeps the enum: every call takes f(E) or g(C), and f(uint) is never emitted.
enum E : uint { A, B };
enum class C : uchar { X, Y };
typedef enum { P, Q } T;
static uint f(E) { return 11; }
static uint f(uint) { return 22; }
static uint g(C) { return 11; }
static uint h(T) { return 11; }
static uint h(uint) { return 22; }
kernel void k(device E* e [[buffer(0)]], device char* c [[buffer(1)]], device uint* w [[buffer(2)]], device T* t [[buffer(3)]]) {
	auto a = *(e + 1);
	auto b = e[2];
	auto d = *(device E*)c;
	auto i = B;
	auto s = *(device C*)(c + 4);
	const auto n = t[1];
	w[0] = f(a) + f(b) + f(d) + f(i) + g(s) + h(n);
	if (a == B && s == C::Y) {
		a = A;
		w[1] = a;
	}
	device auto* p = e;
	*p = a;
	auto q = (device E*)c;
	w[2] = f(q[1]);
}

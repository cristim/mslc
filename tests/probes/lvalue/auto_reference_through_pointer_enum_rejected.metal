// EXPECT: error the auto variable "r" would have the enum type E, which is not lowered yet
// Dropping the enum would call f(uint).
enum E : uint { A, B };
static uint f(E) { return 11; }
static uint f(uint) { return 22; }
kernel void k(device char* o [[buffer(0)]], device uint* w [[buffer(1)]]) {
	device auto& r = *(device E*)o;
	w[0] = f(r);
}

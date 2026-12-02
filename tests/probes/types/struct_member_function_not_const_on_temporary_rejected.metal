// EXPECT: error is a temporary
// Apple accepts a non-const member function on a returned value; mslc refuses it because "this" is a
// reference to a variable (known-issues.md). The probe pins the reject path.
struct Acc { float sum; void add(float v) { sum += v; } float get() const { return sum; } };
Acc make() { Acc a = {1.0f}; return a; }
kernel void k(device float* out [[buffer(0)]])
{
	make().add(1.0f);
	out[0] = make().get();
}

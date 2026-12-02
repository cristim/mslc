// EXPECT: error is const or in constant memory
// Apple: 'this' argument to member function 'add' has type 'const Acc', but function is not marked const.
struct Acc { float sum; void add(float v) { sum += v; } };
kernel void k(device float* out [[buffer(0)]])
{
	const Acc a = {0.0f};
	a.add(1.0f);
	out[0] = a.sum;
}

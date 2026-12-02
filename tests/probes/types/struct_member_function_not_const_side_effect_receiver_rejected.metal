// EXPECT: error side effect
// The receiver is named twice by the lowering, so an index that calls a function would run it twice.
// Apple accepts this; the probe pins the reject path.
struct Acc { float sum; void add(float v) { sum += v; } };
int next(thread int& i) { i += 1; return i - 1; }
kernel void k(device float* out [[buffer(0)]])
{
	Acc a[2] = {{0.0f}, {0.0f}};
	int i = 0;
	a[next(i)].add(1.0f);
	out[0] = a[0].sum + float(i);
}

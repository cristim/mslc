// EXPECT: error called on an object in device, constant or threadgroup memory
// Apple: cannot initialize object parameter of type 'Acc' with an expression of type 'device Acc'.
struct Acc { float sum; void add(float v) { sum += v; } };
kernel void k(device Acc* out [[buffer(0)]])
{
	out[0].add(1.0f);
}

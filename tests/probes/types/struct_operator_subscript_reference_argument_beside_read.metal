// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: an element passed by reference beside a by-value argument that calls operator[]: on another object,
// and on the same object when the operator only returns its place. Compared by value in the diffcheck kernel.
struct Q { float v[4]; float operator[](int i) const thread { return v[i]; } thread float& operator[](int i) thread { return v[i]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_read(device float* out [[buffer(0)]]) { Q q = {{1,2,3,4}}; float arr[4] = {1,2,3,4}; addTo(arr[2], q[3]); addTo(q.v[2], q[1]); addTo(q[1], q[2]); out[0] = arr[2] + q.v[2] + q.v[1]; }

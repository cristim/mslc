// EXPECT: valid
// DISASM-NOT: OpFunctionCall
// Refs #470: the const and non-const pair of a class template, as a place: step value and reference local.
template <typename T, int N> struct Vec { T v[N]; T operator[](int i) const thread { return v[i]; } thread T& operator[](int i) thread { return v[i]; } };
kernel void struct_operator_subscript_template_places(device float* out [[buffer(0)]]) { Vec<float, 4> a = {{1,2,3,4}}; float x = a[1]++; thread float& r = a[2]; r += x; out[0] = a.v[2]; }

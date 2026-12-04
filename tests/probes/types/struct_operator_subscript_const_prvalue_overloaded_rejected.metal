// EXPECT: error is not const
// Refs #470: calling non-const member on const prvalue from overloaded helper is rejected.
struct S { float v; float mut() { v += 1.0f; return v; } };
const S pick(int k) { return S{float(k)}; }
S pick(float k) { return S{k}; }
kernel void k(device float* out [[buffer(0)]]) {
    out[0] = pick(1).mut();
}

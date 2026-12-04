// EXPECT: error enum
// Refs #470: disagreeing operator[] enum return still enforces scoped enum conversion rules.
enum class E : int { A = 1 };
struct ES {
    E operator[](int i) const { return E::A; }
    int operator[](uint i) const { return int(i); }
};
kernel void k(device float* out [[buffer(0)]]) {
    ES es = ES{};
    int y = es[0];
    out[0] = float(y);
}

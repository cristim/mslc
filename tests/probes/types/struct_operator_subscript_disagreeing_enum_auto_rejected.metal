// EXPECT: error enum
// Refs #470: auto variable initialized from enum-returning operator[] overload keeps enum type.
enum class E : int { A = 1 };
struct ES {
    E operator[](int i) const { return E::A; }
    int operator[](uint i) const { return int(i); }
};
kernel void k(device float* out [[buffer(0)]]) {
    ES es = ES{};
    auto y = es[0];
    int z = y + 1;
    out[0] = float(z);
}

// EXPECT: error enum
// Refs #470: disagreeing operator[] return prevents assigning int overload to scoped enum.
enum class E : int { A = 1 };
struct ES {
    E operator[](int i) const { return E::A; }
    int operator[](uint i) const { return int(i); }
};
kernel void k(device float* out [[buffer(0)]]) {
    ES es = ES{};
    E x = es[1u];
    out[0] = x == E::A ? 1.0f : 0.0f;
}

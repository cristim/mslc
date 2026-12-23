// EXPECT: valid
// Measured on Apple (MS-27): T of "device T *" keeps coherent; T by value and "coherent device T *" do not.
template <typename T> void pointee(device T *p) {
    static_assert(is_same_v<T, coherent uint>, "coherent");
    static_assert(!is_same_v<T, uint>, "not plain");
    T x = p[0];
    p[1] = x;
}
template <typename T> void value(T x) { static_assert(is_same_v<T, uint>, "by value"); }
template <typename T> void consumed(coherent device T *p) { static_assert(is_same_v<T, uint>, "consumed"); }
kernel void k(coherent device uint *a [[buffer(0)]]) {
    pointee(a);
    value(a[1]);
    consumed(a);
}

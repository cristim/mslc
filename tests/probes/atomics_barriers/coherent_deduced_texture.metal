// EXPECT: valid
// A coherent pointer deduces the sampled type of a texture too, and the more specialised of two templates wins.
template <typename T> void f(device T *p, texture2d<T, access::write> t) { t.write(vec<T, 4>(p[0]), uint2(0)); }
template <typename T> void g(coherent device T *p, texture2d<T, access::write> t) { t.write(vec<T, 4>(p[0]), uint2(1)); }
template <typename T> uint h(device T *p) { return 1; }
template <typename T> uint h(coherent device T *p) { return 2; }
kernel void k(coherent device float *a [[buffer(0)]], texture2d<float, access::write> t [[texture(0)]]) {
    f(a, t);
    g(a, t);
    a[1] = h(a);
}

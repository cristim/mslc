// MS-20: ctad forms //! grid 1; buffer 0 uint 4 0
template <typename T> struct P { T a; T b; P(T x, T y) : a(x), b(y) {} };
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { P p(1u, 2u); P q = p; P r{ushort(3), ushort(4)}; auto s = P(1.5f, 2.0f); o[0] = p.a + q.b; o[1] = sizeof(q); o[2] = sizeof(r); o[3] = uint(s.a * 10); }

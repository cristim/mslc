// MS-19: class template argument deduction //! grid 1; buffer 0 uint 4
template <typename T> struct B { T v; B(T x) : v(x) {} }; kernel void k(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]]) { B b(3u); array a = { 1u, 2u, 3u }; o[0] = b.v; o[1] = a[1]; }

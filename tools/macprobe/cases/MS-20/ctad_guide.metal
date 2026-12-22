// MS-20: ctad guide //! grid 1; buffer 0 uint 4 0
template <typename T> struct B { T v; }; template <typename T> B(T) -> B<T>;
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { B b{4u}; o[0] = b.v; }

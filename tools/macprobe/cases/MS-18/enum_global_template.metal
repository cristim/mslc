// MS-18: constant from a template call with an enum //! grid 4; buffer 0 uint 4; buffer 1 uint 8 1 2 3 4 5 6 7 8
enum E { a = 2, b }; template <typename T> constexpr T f(T x) { return x; } constant int c = f(b); kernel void k(device uint *o [[buffer(0)]], device uint *d [[buffer(1)]], uint g [[thread_position_in_grid]]) { o[g] = c; }

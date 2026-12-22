// MS-20: ctad unnamed enum //! grid 1; buffer 0 uint 4 0
enum { A = 3 };
template <typename T> struct W { T v; W(T x) : v(x) {} };
template <typename T> uint id(T) { return 1; } static uint id(uint) { return 2; } static uint id(int) { return 3; }
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { W w(A); o[0] = id(w.v); o[1] = sizeof(w); }

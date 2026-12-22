// MS-19: standard attributes //! grid 1; buffer 0 uint 4
struct [[deprecated("x")]] A { [[maybe_unused]] uint a; uint b; }; [[nodiscard]] uint h([[maybe_unused]] uint x) { return 1; } kernel void k(device uint *o [[buffer(0)]], constant uint *c [[buffer(1)]], uint g [[thread_position_in_grid]]) { [[maybe_unused]] uint x = 1; uint y [[maybe_unused]] = 2; o[0] = h(3); }

// MS-20: policy static function //! grid 1; buffer 0 uint 4 0
struct Add { static uint apply(uint a, uint b) { return a + b; } enum { id = 7 }; };
template <typename Op> uint reduce(uint a, uint b) { return Op::apply(a, b) + Op::id; }
kernel void k(device uint *o [[buffer(0)]], uint g [[thread_position_in_grid]]) { o[0] = reduce<Add>(3, 4); }

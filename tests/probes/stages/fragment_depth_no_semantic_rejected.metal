// EXPECT: error has no [[color(n)]]
// MSL 5.2.3.5: with more than one colour field, each needs [[color(n)]].
struct O { float d [[depth(any)]]; float e; float g; };
fragment O f() { O o; return o; }

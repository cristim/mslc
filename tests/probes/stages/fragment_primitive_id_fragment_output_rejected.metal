// EXPECT: error has [[primitive_id]], which is not valid on a fragment output
struct O { uint x [[primitive_id]]; }; fragment O f() { O o; return o; }

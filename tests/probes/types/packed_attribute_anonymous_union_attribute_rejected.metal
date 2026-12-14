// EXPECT: error an attribute on an anonymous union in "P" is not lowered
//
// Apple accepts packed on an anonymous union (f at 1, sizeof 6). mslc reads no attribute there; packed on the
// struct that holds the union gives the same layout and is lowered.
struct P { char c; union __attribute__((packed)) { float f; int i; }; char d; };
kernel void packed_attribute_anonymous_union_attribute_rejected(device P *b [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    b[i].f = 1;
}

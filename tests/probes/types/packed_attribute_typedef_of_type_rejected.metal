// EXPECT: error an __attribute__ after the type of a typedef
//
// Apple ignores packed on a typedef of an existing struct, with a warning. mslc reads no attribute there.
struct P { char c; float a; };
typedef P __attribute__((packed)) PT;
kernel void packed_attribute_typedef_of_type_rejected(device PT *b [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    b[i].a = 1;
}

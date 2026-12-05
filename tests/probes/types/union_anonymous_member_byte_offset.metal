// EXPECT: valid
// The union starts at byte 4 of Block (after the uchar and its padding to the union's alignment), and m is
// the second half of the first alternative: byte 2 in the union. The chain's last index is that byte offset.
// DISASM-MATCH: OpAccessChain %_ptr_PhysicalStorageBuffer_uchar %[^ ]+ %[^ ]+ %[^ ]+ %[^ ]+ %uint_2
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 4
#include <metal_stdlib>
using namespace metal;

struct Block {
    uchar tag;
    union {
        struct { half d; half m; };
        half2 dm;
    };
};

kernel void union_anonymous_member_byte_offset(device const Block* in [[buffer(0)]], device float* out [[buffer(1)]],
    uint i [[thread_position_in_grid]]) {
    out[i] = float(in[i].m);
}

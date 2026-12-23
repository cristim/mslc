// EXPECT: error assigning to a member or element of a conditional expression is not supported
// One arm is const device, so the pointer the conditional gives must not be stored through.
struct Node { float v; device Node *next; };
kernel void struct_pointer_member_conditional_store_rejected(device Node *w [[buffer(0)]],
    const device Node *r [[buffer(1)]], uint i [[thread_position_in_grid]])
{ (i > 1 ? w : r)->next = w; }

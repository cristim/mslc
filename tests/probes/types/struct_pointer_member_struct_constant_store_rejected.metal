// EXPECT: error cannot store through "next", which is in the constant address space or declared const
// A pointee that is constant is read only, however far along a chain it is reached.
struct Node { float value; constant Node *next; };
kernel void struct_pointer_member_struct_constant_store_rejected(device Node *n [[buffer(0)]])
{ n->next->value = 1.0; }

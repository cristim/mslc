// EXPECT: error cannot store through "next", which is in the constant address space or declared const
// A pointee that is const device is read only, however far along a chain it is reached.
struct Node { float value; const device Node *next; };
kernel void struct_pointer_member_struct_const_device_store_rejected(device Node *n [[buffer(0)]])
{ n->next->value = 1.0; }

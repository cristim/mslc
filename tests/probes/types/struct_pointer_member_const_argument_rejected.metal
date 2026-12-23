// EXPECT: error is const, and parameter "n" is a pointer that can change it
// A pointer member to const does not convert to a pointer that can write.
struct Node { float v; const device Node *next; };
void put(device Node *n) { n->v = 1.0; }
kernel void struct_pointer_member_const_argument_rejected(device Node *n [[buffer(0)]])
{ put(n->next); }

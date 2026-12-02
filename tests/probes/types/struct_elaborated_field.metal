// EXPECT: valid
// DISASM: OpTypeStruct
//
// C-style elaborated specifiers: "struct Point origin;" in a field, and a tag declared with "struct Name;" first
// and with "typedef struct Name Name;" before it is defined. Apple accepts all of it (gpui's generated shaders).
#include <metal_stdlib>
using namespace metal;
struct Later;
typedef struct Rems Rems;
typedef struct Point { float x; float y; } Point;
typedef struct Rect { struct Point origin; struct Point size[2]; } Rect;
typedef struct Rems { float v; } Rems;
kernel void struct_elaborated_field(device Rect* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i].origin.y = (float)i; out[i].size[1].x = 2.0f; }

// EXPECT: valid
// A struct is passed with a thread pointer that was never assigned, as C++ allows for a member nothing reads. The
// fragment stage of a generated shader does so when its struct is shared with the vertex stage.
#include <metal_stdlib>
using namespace metal;
struct Vertex { float2 position; };
struct Scale { float2 factor; };
struct Io { constant Scale* scale; thread float4* color; thread Vertex* geometry; };
static float2 place(Io io) { return io.geometry->position * io.scale->factor; }
static float4 tint(Io io, float2 at) { return *io.color + float4(at * io.scale->factor, 0, 0); }
static float4 shade(Io io, float2 at) { return tint(io, at) * tint(io, at.yx); }
vertex float4 v(constant Scale* scale [[buffer(0)]], uint id [[vertex_id]]) {
	Vertex geometry = {float2(id & 1, id >> 1)};
	Io io;
	io.scale = scale;
	io.geometry = &geometry;
	return float4(place(io), 0, 1);
}
fragment float4 f(float4 at [[position]], constant Scale* scale [[buffer(0)]]) {
	float4 color = 1;
	Io io;
	io.scale = scale;
	io.color = &color;
	float4 sum = 0;
	for (int i = 0; i < 4 && shade(io, at.xy).x > 0; ++i) {
		sum += shade(io, at.xy);
	}
	return sum;
}

// An array member takes the elements that follow where it has no braces of its own. Each is evaluated once.
struct Inner { float x; float y; };
struct Values { float head; float list[3]; float tail; };
struct Pairs { Inner list[2]; float tail; };
struct Vectors { float2 list[3]; };
static float sum(Vectors v) { return v.list[0].x + v.list[1].y * 2 + v.list[2].x * 3; }
kernel void k(device float* o [[buffer(0)]]) {
	Values all = {o[4]++, o[4]++, o[4]++, o[4]++, o[4]++};
	Values part = {o[5], o[6]++};
	Values again = {1, o[4], 2u, true, 5, .list = {o[7]}};
	Pairs pairs = {Inner{o[4], o[5]}, Inner{o[6], o[7]}, o[8]};
	o[0] = all.head + all.list[0] * 2 + all.list[1] * 3 + all.list[2] * 4 + all.tail * 5;
	o[1] = part.head + part.list[0] * 2 + part.list[1] * 3 + part.list[2] * 4 + part.tail * 5;
	o[2] = again.list[0] + again.list[1] * 2 + again.tail * 3;
	o[3] = pairs.list[0].x + pairs.list[1].y * 2 + pairs.tail * 3;
	o[4] = sum(Vectors{float2(o[4]), float2(o[5], 1), float2(2)});
}

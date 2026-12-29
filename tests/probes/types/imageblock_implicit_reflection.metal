// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// REFLECT: "implicit_imageblock": true
// REFLECT-NOT: "imageblock": {
#include <metal_stdlib>
using namespace metal;

struct Colour { half4 value [[color(0)]]; };

kernel void implicitImageblock(imageblock<Colour, imageblock_layout_implicit> block,
    ushort2 position [[thread_position_in_threadgroup]]) {
    Colour colour = block.read(position);
    colour.value = 1.0h - colour.value;
    block.write(colour, position);
}

// KING - skin 45 (HMYBE) - mirror-split livery
// Skin 45 maps its left and right halves onto the SAME texture pixels (mirrored UVs), so any
// text on the body would read backwards on one side. The image therefore holds two copies of
// the skin side by side (left half / right half). Mirror-image triangles have opposite
// texture-space winding on screen, so the sign of the UV derivative determinant tells this
// pixel which half of the image to read. Pixel shader only; the game's own skinning is untouched.
// If the text ever shows mirrored in game, swap 0.0 and 0.5 below.
texture gTexture;
sampler LiverySampler = sampler_state { Texture=<gTexture>; MinFilter=Linear; MagFilter=Linear; MipFilter=Linear; AddressU=Clamp; AddressV=Wrap; };
float4 livery(float2 uv:TEXCOORD0):COLOR0
{
    float2 dx = ddx(uv);
    float2 dy = ddy(uv);
    float half_offset = (dx.x * dy.y - dx.y * dy.x) > 0 ? 0.0 : 0.5;
    float2 t = float2(0.002 + frac(uv.x) * 0.496 + half_offset, uv.y);
    return tex2D(LiverySampler, t);
}
technique SAFGMirrorSplitLivery { pass P0 { AlphaBlendEnable=TRUE; SrcBlend=SRCALPHA; DestBlend=INVSRCALPHA; ZWriteEnable=FALSE; DepthBias=-0.0002; PixelShader=compile ps_2_a livery(); } }

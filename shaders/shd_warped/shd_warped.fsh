//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

void main()
{
    gl_FragColor = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord );
	//vec4 tex = texture2D( gm_BaseTexture, v_vTexcoord );
    //gl_FragColor = mix(vec4(v_vColour.xyz,1.0) * tex,vec4(1.0,1.0,1.0,tex.a), v_vColour.a);
}

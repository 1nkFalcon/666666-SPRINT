//
// Simple passthrough vertex shader
//
attribute vec3 in_Position;                  // (x,y,z)
//attribute vec3 in_Normal;                  // (x,y,z)     unused in this shader.
attribute vec4 in_Colour;                    // (r,g,b,a)
attribute vec2 in_TextureCoord;              // (u,v)

varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform vec2 u_base;
uniform vec2 u_horizon;
uniform float u_refx;
uniform float u_close;

uniform float u_yoffset;

vec2 transformed(vec2 c) {
	float xd = c.x - u_refx;
	float yp = c.y / u_base.y;
	
	float warp = yp*yp*yp*yp;
	yp = 1.0/(1.0-warp/2.0)-1.0;
	
	//vec2 xr = vec2(_xdiff / room_width * horizonWidth, _xdiff / room_width * closeWidth);
	vec2 f = vec2(mix(xd / u_base.x * u_horizon.x,xd / u_base.x * u_close,yp) + u_base.x/2.0, mix(u_horizon.y,u_base.y + u_yoffset,yp));
	return f;
	//return c;
}

void main()
{
    vec4 object_space_pos = vec4( in_Position.x, in_Position.y, in_Position.z, 1.0);
	
	object_space_pos.xy = transformed(object_space_pos.xy);
	
    gl_Position = gm_Matrices[MATRIX_WORLD_VIEW_PROJECTION] * object_space_pos;
    
    v_vColour = in_Colour;
    v_vTexcoord = in_TextureCoord;
}

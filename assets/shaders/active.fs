extern float progress;
extern float charges;
extern float cost;
extern float time;
extern vec4 uie_details;
extern vec2 mall_active;
extern number uie_scale;
extern number uie_rot;

vec3 getColour(int id) { // for once the shader is working
	vec3 colours[5];
	
	colours[0] = vec3(55.,	66.,	68.)/255.;		// G.C.BLACK
	colours[1] = vec3(75.,	194.,	146.)/255.;		// G.C.GREEN
	colours[2] = vec3(253.,	162.,	0.)/255.;		// G.C.ORANGE
	colours[3] = vec3(0,	157.,	255.)/255.;		// G.C.BLUE
	colours[4] = vec3(136,	103.,	165.)/255.;		// G.C.PURPLE
	// if you get this many levels of overcharge you have a problem :)
	int id2 = id>4?int(mod(id-1,4))+1:id;
	return colours[id2];
}

vec3 l_black = vec3(79.,99.,103.)/255.; // G.C.L_BLACK

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords ) {
	vec2 uv = (screen_coords - uie_details.xy) / uie_details.zw;
	//return vec4(uv,0,1);
	float offset = mod(progress,1.)==0.?0:sin((time*-2+uv.x+uv.y*.15)*3.1415926535)*.01; // pi :)
	if (mall_active.x < 0.00001) {uv.y += 0.00001;}
	if (uie_scale < 0.00001) {uv.y += 0.00001;}
	if (uie_rot < 0.00001) {uv.y += 0.00001;}

	vec4 c = vec4(getColour(1-mod(progress,1.) < uv.y+offset ? int(ceil(progress)) : int(floor(progress))),1.);
	bool bar = abs(mod(1-uv.y-.5/charges,1./charges)*charges-.5)<.01*charges;
	bar = bar && abs(uv.x-.5)<.3;
	bar = bar && abs(uv.y-.5)<.49;
	c = bar ? vec4(abs((1-uv.y)*charges-cost)<.01*charges ? vec3(1):l_black,c.a) : c;
	return c;
}
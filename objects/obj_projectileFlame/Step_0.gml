/// @desc Applies altered physics.

//grav increases the object's downwards speed by raising vsp. Does not do so past the terminal velocity.
vsp = phys_gravity(vsp, grav, TERMINAL_VELOCITY);

//Friction will reduce horizontal speed. This is reduced while in the air.
hsp = phys_friction(hsp, frict, grounded);
	
//Collision with walls. The object's position is changed after each collision function.
if (phys_wall_collision()) || (phys_floor_collision())
{
	vsp = 0;
	hsp = 0;
	grav = 0;
}

if (!grounded)
{
	hspExt = 0;
	vspExt = 0;
}
	
var _vspTotal = vsp + vspExt;
var _hspTotal = hsp + hspExt;
	
	
y += _vspTotal;
x += _hspTotal;

y = round(y);
x = round(x);
	

duration--;
if (duration < 0)
{
	instance_destroy();	
}
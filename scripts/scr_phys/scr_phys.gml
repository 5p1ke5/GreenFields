/// @function phys_initialize(gravity, friction, hsp, vsp, collision)
/// @description Initializes physics variables.
/// @param _grav How many pixels the object is pulled down by each step.
/// @param _frict How much horizontal speed is reduced each step while it is non-zero.
/// @param _hsp Horizontal speed.
/// @param _vsp vertical speed
/// @param _isSolid Whether the object stops when it collides with blocks.
function phys_initialize(_grav = 0, _frict = 0, _hsp = 0, _vsp = 0, _isSolid = true) 
{

	//Initializes instance variables.
	grav = _grav;
	frict = _frict;
	hsp = _hsp;
	hspExt = 0;
	vsp = _vsp;
	vspExt = 0;
	isSolid = _isSolid;
	
	//If the object is falling through one-way platforms.
	fallThrough = false;
	
	//The object is considered grounded if they are directly above a block.
	grounded = collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, GROUND, false, true);
}

/// @function phys_force_add(_force, _accel, _max)
/// @description Accelerates a given force value up to a maximum number. If this would exceed the given max attempst to accelerate the speed up to the max unless already there. Returns the possibly modified value.
/// @param _force the base value to be added to. Usually hsp or vsp.
/// @param _accel the number to be added to the _force variable.
/// @param _max the maximum value that _force can be set to.
function phys_force_add(_force, _accel, _max)
{
	
	/*
	//if the input force is alraedy greater than the max just returns the _force unless the signs are different
	if (abs(_force) >= abs(_max))
	{
		if (sign(_accel) != sign(_force))
		{
			_force += _accel;	
		}
		return _force;
	}
	
	var _sign = sign(_accel);
	
	_force += _accel;
	_force = min(abs(_force), _max);
	
	return _force * _sign;
	*/
	
	var _newForce = _force + _accel;
	
	if (_newForce >= 0)
	{
		if (_newForce > _max)
		{
			return min(_force, _newForce);	
		}
		
		return _newForce;
	}
	
	if (_newForce < -_max)
	{
		return max(_force, _newForce);	
	}
	
	return _newForce;
	
}



/// @function phys_floor_collision() 
/// @description Stops the player if they would touch a block vertically. Returns true if collided with something, false if not.
function phys_floor_collision() 
{
	grounded = false;
	var _vspTotal = vsp + vspExt;
	
	
	
	//Checks every pixel in the player's path for collision.
	for (var _i = 0; (abs(_i) < abs(_vspTotal)); _i += sign(_vspTotal))
	{
	    //If there is a collision, it will move the player as close to the object as possible and then stop. 
		
		// Block collision. 
		var _collision = instance_place(x, y + _i + sign(_vspTotal), BLOCK); 
		if (_collision)
		{
			y += _i;
			
			//Makes character 'bonk' if they hit a ceiling (solution to sticking in ceilings problem thats hacky but i like how it looks)
			if (vsp < 0)
			{
				y -= vsp;	
			}
			else //Otherwise the player is grounded.
			{
				grounded = true;	
			}
			
			vsp = 0;
			vspExt = 0;
			return true;
		}

		//Exits loop early if going upwards cause then it doesn't need to bother with one way platform things.
		if (vsp < 0)
		{
			continue;
		}
		
		//Also doesn't need to do oneWay things if fallThrough is true.
		if (fallThrough)
		{
			continue;	
		}
		
		
		// Oneway platform collision.
		var _collisions = instance_place_array(x, y + _i + 1, ONEWAY, true);
		for (var _ii = 0; _ii < array_length(_collisions); _ii++) 
		{
		    if (bbox_bottom - 1) <= (_collisions[_ii].bbox_top)
			{
				y += _i;
				grounded = true;
				vsp = 0;
				vspExt = 0;
				return true;
			}
		}
	}
	
	return false;
}

/// @function phys_wall_collision()
/// @description Detects collision with walls. If a collision is detected then moves the calling instance as close to the wall as possible and stops them. Returns true if collided with something, false if not.
function phys_wall_collision() 
{
	var _hspTotal = hsp + hspExt
	
	//Checks every pixel in the object's path for collision.
	for (var _i = 0; (abs(_i) < abs(_hspTotal)) || (place_meeting(x + _i, y, BLOCK)); _i += sign(_hspTotal))
	{
	    //If there is a collision, it will move the player as close to the object as possible and then stop. 
		var _collision = instance_place(x + _i, y, BLOCK);
		if (_collision)
		{
	        x += _i - sign(_hspTotal);
	        hsp = 0;
			hspExt = 0;
			return true;
		}	
	}
	
	return false;
}







/// @function phys_friction(hsp, friction, grounded)
/// @description Applies friction to a horizontal speed variable. Returns new horizontal speed.
/// @param hsp Horizontal speed.
/// @param friction Friction variable.
/// @param grounded Whether the object is on the ground or not.
function phys_friction(_hsp, _frict, _grounded) 
{
	//Friction will reduce horizontal speed. This is reduced while in the air.
	  _hsp -= (_frict * sign(_hsp)) * (1 / (power(10, !_grounded)));

	//If hsp is lower than the friction value, it just sets hsp to 0.
	if (abs(_hsp) < _frict)
	{
	    return 0;
	}

	//Returns new hsp
	return _hsp;
}

/// @function phys_gravity(_vsp, _grav, _terminalVelocity)
/// @description applies gravity. Returns the new VSP value.
/// @param _vsp the vsp value gravity will be applied to.
/// @param _grav the value that will be applied to vsp.
/// @param _terminalVelocity The maximum gravity that can be applied.
function phys_gravity(_vsp, _grav, _terminalVelocity) 
{
	_vsp = min(_vsp + _grav, _terminalVelocity) 

	return _vsp;
}


/// @function phys_step()
/// @description Place in the step event to activate physics.
function phys_step() 
{
	//grav increases the object's downwards speed by raising vsp. Does not do so past the terminal velocity.
	vsp = phys_gravity(vsp, grav, TERMINAL_VELOCITY);

	//Friction will reduce horizontal speed. This is reduced while in the air.
	hsp = phys_friction(hsp, frict, grounded);
	
	//Collision with walls. The object's position is changed after each collision function.
	if (isSolid)
	{
	    phys_floor_collision();
	    phys_wall_collision();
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
	
	//Checks if the object is on the ground.
	//grounded = collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, GROUND, false, true);
}
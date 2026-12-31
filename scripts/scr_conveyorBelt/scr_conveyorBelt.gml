/// @function conveyor_initialize(_hsp = 0)
/// @desc Initializes variables for a conveyor belt.
/// @param _hsp Horizontal speed of the platform.
function conveyor_initialize(_hsp = 2)
{
	hsp = _hsp;
	image_speed *= sign(_hsp);
}


///@function conveyor_step()
///@desc Moves objects on top of the conveyor.
function conveyor_step()
{
	//Gets an array of all physics objects on top of this one.
	var _onTop = collision_rectangle_array(bbox_left, bbox_top - 1, bbox_right, bbox_top, PHYSICS, false, true, false);
	for (var _i = 0; _i < array_length(_onTop); _i++) 
	{
		var _hsp = hsp;
		var _top = bbox_top;
	
		with (_onTop[_i])
		{
		    if ((bbox_bottom - 1) >= _top)
			{
				break;
			}
		
			hspExt = _hsp;
		}
	}
}

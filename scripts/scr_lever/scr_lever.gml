/// @function lever_initialize(_linked = noone)
/// @description Initializes variables for a lever
/// @param _linked Linked instance that will be activated when the lever is interacted with. This can be an array as well.
function lever_initialize(_linked = noone)
{
	activated = false;
	linked = _linked;
}


/// @function lever_activate()
/// @description Activates the lever, calls user event 1 on the linked object.
function lever_activate()
{
	activated = !activated;
	image_xscale = -image_xscale;
	
	//If it's an array, iterates through all array items and calls event 1 for each one.
	if (is_array(linked))
	{
		for (var _i = 0; _i < array_length(linked); _i++) 
		{
			with (linked[_i])
			{
				event_user(1);
			}
		}	
		return;
	}
	
	//Otherwise just calls event 1 for the one linked item.
	with (linked)
	{
		event_user(1);
	}
}
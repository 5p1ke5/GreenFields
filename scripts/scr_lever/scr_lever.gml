/// @function lever_initialize(_linked = noone)
/// @description Initializes variables for a lever
/// @param _linked Linked instance that will be activated when the lever is interacted with.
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
	
	//Double check how this works on linked = noone;
	with (linked)
	{
		event_user(1);
	}
}
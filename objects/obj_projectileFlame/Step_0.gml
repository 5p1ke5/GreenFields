/// @desc Applies physics.
phys_step();

duration--;
if (duration < 0)
{
	instance_destroy();	
}
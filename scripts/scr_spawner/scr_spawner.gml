

function spawner_initialize(_spawn, _spawnX = x, _spawnY = y, _interval = SECOND, _timer = _interval, _active = true)
{
	spawn = _spawn;
	spawnX = _spawnX;
	spawnY = _spawnY;
	interval = _interval;
	timer = _timer;
	active = _active;
}


function spawner_tick()
{
	if (!active)
	{
		return;	
	}
	
	timer--;
	if (timer < 0)
	{
		timer = interval;
		instance_create_depth(spawnX, spawnY, depth, spawn);
	}
}
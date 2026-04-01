

var AMEN = new FlxSprite();
AMEN.loadGraphic("images/stages/streetmagic/toot.png");

AMEN.screenCenter();
AMEN.scale.set(3, 3);

function postCreate() { 
	GameOverSubstate.script = 'data/scripts/gameovers/grap';
	AMEN.cameras = [camHUD2];
	add(AMEN);
	AMEN.visible = false;

}

function stepHit(step)
	{
		switch (step)
		{
			case 126:
				AMEN.visible = true;
			case 192:
				AMEN.visible = false;
			
		}
	}
	
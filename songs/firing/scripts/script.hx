import flixel.tweens.FlxTween;
import funkin.shaders.CustomShader;
import funkin.game.PlayState;


FUCK = new FlxCamera(0, 0, 960, 720);
FUCK.bgColor = FlxColor.TRANSPARENT;
FlxG.cameras.add(FUCK, false);

var staticSound:FlxSound;
staticSound = FlxG.sound.load(Paths.sound("docStatic"));

var _static:CustomShader;

var docTitlecard = new FlxSprite();
docTitlecard.loadGraphic("images/stages/doc/firing.png");
docTitlecard.visible = false;
docTitlecard.antialiasing = true;
docTitlecard.screenCenter();
			

function create()
{
	PlayState.instance.introLength = 9;
	
}

function postCreate()
	{
		docTitlecard.cameras = [FUCK];
		add(docTitlecard);
		_static = new CustomShader('tvStatic');
		camGame.visible = false;
		camHUD.visible = false;
		
	}

	function onCountdown(event:CountdownEvent)
	{	
		event.cancel();
		switch(event.swagCounter) {
			case 0: 
				FUCK.addShader(_static);
				staticSound.play(true);

			case 1: 
				FUCK.removeShader(_static);
				docTitlecard.visible = true;
				staticSound.stop();


			case 5: 	
				FUCK.addShader(_static);
				docTitlecard.visible = false;
				staticSound.play(true);

			case 7: 
				FUCK.removeShader(_static);
				camGame.visible = true;
				docTitlecard.destroy();
				staticSound.stop();

	
				
		};
	}

var time:Float = 0;


function update(elapsed)
{
	_static.iTime = time;
	time += elapsed;
}

function stepHit(step)
{
	switch (step)
	{
		case 16:
			camHUD.visible = true;

	}
}

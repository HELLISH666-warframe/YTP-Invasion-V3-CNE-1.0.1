var shittyTimeee = false;
var defaultFPS = window.frameRate;
var lq = new CustomShader('Shit');
var watermark = new FlxSprite();
//wood2 = new Character(0, 0, "wood2", false);

watermark.loadGraphic("images/stages/mm2/hypercam.png");
watermark.scale.set(1.5, 1.5);
watermark.updateHitbox();

var popup:FlxSprite = new FlxSprite();

popup.frames = Paths.getFrames("stages/mm2/Virus_Popup");
popup.animation.addByPrefix("appear", "virus popup instance", 24, false);
popup.scale.set(0.7, 0.7);
popup.screenCenter();


function postCreate() { 
	watermark.cameras = [camHUD2];
	add(watermark);
	watermark.visible = false;
	popup.cameras = [camHUD2];
	add(popup);
	popup.visible = false;

	camGame.followLerp = 0.05;
}

function onCountdown(event)
	{
		trace("herwe go "+event.swagCounter);

		if (curBeat < 0) event.cancel();
			
		event.soundPath = null;
		event.spritePath = switch(event.swagCounter) 
		{
			case 0: null;
			case 1: 'game/hud/mm2/hereready';
			case 2: 'game/hud/mm2/hereset';
			case 3: 'game/hud/mm2/herego';
		};
			
	}
	


function beatHit(curBeat)
	{
		if (curBeat % 1 == 0 && shittyTimeee && FlxG.save.data.fpschanges_toggle){
			window.frameRate = FlxG.random.int(10, 24);
			trace('fps = ' + window.frameRate);
		}
	}

function stepHit(step)
{
	switch (step)
	{
		case 240: countdown(0);
		case 244: countdown(1);
		case 248: countdown(2);
		case 252: countdown(3);
		case 1008: camGame.followLerp = 0;
		case 1024: camGame.followLerp = 0.05;

		case 1184:
			shittyTimeee = true;
			camGame.addShader(lq);
			camHUD.addShader(lq);
			camHUD2.addShader(lq);
			watermark.visible = true;
		case 1408:
			shittyTimeee = false;
			window.frameRate = defaultFPS;
			camGame.removeShader(lq);
			camHUD.removeShader(lq);
			camHUD2.removeShader(lq);
			watermark.visible = false;
        case 1824:
			popup.visible = true;
		    popup.animation.play('appear');

		case 1904:
			FlxTween.tween(dad, {x: 3000}, 2, {ease: FlxEase.linear});
			dad.y -= 40;
			
	}
	
	if (step >= 1904)
	{
		if (step % 2)
		{
			dad.angle = -10;
		}
		else
		{
			dad.angle = 10;
		}
	}
}
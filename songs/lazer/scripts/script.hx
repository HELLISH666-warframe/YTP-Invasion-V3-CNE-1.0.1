bfshoop = new Character(0, 0, "bf-shoop", false);

FUCK = new FlxCamera(0, 0, 960, 720);
FUCK.bgColor = FlxColor.TRANSPARENT;
FlxG.cameras.add(FUCK, false);


var _static = new CustomShader('tvStatic');
var idk = new CustomShader('coloredVignette');

var docTitlecard = new FlxSprite();
docTitlecard.loadGraphic("images/stages/doc/lazer.png");
docTitlecard.alpha = 0.001;
docTitlecard.antialiasing = true;
docTitlecard.screenCenter();

//boyfriend.camxoffset = -100;
trace(boyfriend);
			
function postCreate()
	{
		//add(thedarkness);
		camGame.visible = false;
		docTitlecard.cameras = [FUCK];
		add(docTitlecard);
        
		camHUD.alpha = 0.001;
		
		camGame.addShader(idk);
		idk.color = [2, 0, 0];
		idk.strength = 2;
		
	}

	function onCountdown(event:CountdownEvent)
	{	
		event.cancel();
	}

var time:Float = 0;
var vigAmount:Float = 0;


function update(elapsed)
{
	_static.iTime = time;
	time += elapsed;
	vigAmount = (FlxMath.lerp(vigAmount, 0, 0.03));
	idk.amount = vigAmount;
}
function vigHit()
{
	if (FlxG.save.data.flashing_toggle)
	{
		vigAmount = 0.7;
	}
}
	 
function stepHit(step)
{
	switch (step)
	{
		case 1:
			FlxTween.tween(docTitlecard, {alpha: 1}, (Conductor.stepCrochet / 1000) * 8);
		case 32:
			FlxTween.tween(docTitlecard, {alpha: 0.001}, (Conductor.stepCrochet / 1000) * 8);
		case 48:
		    FUCK.addShader(_static);
		case 51 | 56 | 58 | 60:
			FUCK.visible = true;
		case 50 | 55 | 57 | 59:
			if (FlxG.save.data.flashing_toggle)
			{
				FUCK.visible = false; 
			}
		case 64:
		  camGame.visible = true;
		  camGame.followLerp = 0.09;
		  docTitlecard.destroy();
		  FUCK.visible = false; 
		  FUCK.removeShader(_static);
		
		case 128:
		  camGame.followLerp = 0.04;
		  FlxTween.tween(camHUD, {alpha: 1}, (Conductor.stepCrochet / 1000) * 2, {ease: FlxEase.quadOut});
		
		case 1080:
			camGame.followLerp = 0.13;
		case 1096:
			camGame.followLerp = 0.09;
		case 1156:
			camGame.followLerp = 0.04;
	}
}

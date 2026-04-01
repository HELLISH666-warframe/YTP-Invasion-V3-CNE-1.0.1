import flixel.tweens.FlxTween;
import funkin.shaders.CustomShader;

var lmao = [];
FUCK = new FlxCamera(0, 0, 960, 720);
FUCK.bgColor = FlxColor.TRANSPARENT;
FlxG.cameras.add(FUCK, false);
var idk = new CustomShader('coloredVignette');


var staticSound:FlxSound;
staticSound = FlxG.sound.load(Paths.sound("docStatic"));

var _static:CustomShader = new CustomShader('tvStatic');

var docTitlecard = new FlxSprite();
docTitlecard.loadGraphic("images/stages/doc/ohmygod.png");
docTitlecard.visible = false;
docTitlecard.antialiasing = true;
docTitlecard.screenCenter();
var vigAmount:Float = 0;
function create()
{
	PlayState.instance.introLength = 9;
	FlxG.cameras.remove(camHUD, false);
	FlxG.cameras.add(camHUD, false);
}
function postCreate()
{
	GameOverSubstate.script = 'data/scripts/gameovers/omg';


	boyfriend.alpha = 0.001;
	for (i in [omgBar, newIcon1, newIcon2]) i.alpha = 0.001;
	camGame.followLerp = 0;
	camGame.focusOn(FlxPoint.weak(120, -50));

	docTitlecard.cameras = [FUCK];
	add(docTitlecard);
	camGame.visible = false;
	camHUD.visible = false;
	playerStrums.forEach(function(e) e.alpha = 0.001);
	idk.color = [2, 0, 0];
	idk.strength = 1;
	FlxTween.num(0, 0.5, (Conductor.stepCrochet / 1000) * 16, {ease: FlxEase.sineInOut, type:FlxTween.PINGPONG}, (val:Float) -> {idk.amount = val;});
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
				FUCK.visible = false;
				camGame.visible = true;
				camHUD.visible = true;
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
function center() {
	FlxTween.cancelTweensOf(camGame.scroll);
	camGame.focusOn(FlxPoint.weak(120, -50));
	boyfriend.alpha = 1;
	dad.alpha = 1;
}

function focusSpider() {
	FlxTween.cancelTweensOf(camGame.scroll);
	camGame.focusOn(FlxPoint.weak(-60, 10));
	FlxTween.tween(camGame.scroll, {x: -740}, (Conductor.stepCrochet / 1000) * 64);
	boyfriend.alpha = 0.001;
	dad.alpha = 1;
}
function focusDoc() {
	FlxTween.cancelTweensOf(camGame.scroll);
	camGame.focusOn(FlxPoint.weak(240, -80));
	FlxTween.tween(camGame.scroll, {x: 0}, (Conductor.stepCrochet / 1000) * 64);
	boyfriend.alpha = 1;
	dad.alpha = 0.001;
}
var epicBeating = false;
function beatHit(beat) {
	if (beat % 2 == 0) if (epicBeating) FlxG.camera.shake(0.004, 0.2, null, true);
}
function stepHit(step)
{
	switch (step)
	{
		case 48:
			boyfriend.alpha = 1;
		case 56:
			playerStrums.forEach(function(e) FlxTween.tween(e, {alpha: 1}, 0.1));
		case 60:	
			for (i in [omgBar, newIcon1, newIcon2]) FlxTween.tween(i, {alpha: 1}, 0.1);
		case 448:
			FlxG.camera.bgColor = 0xFFcbcbcb;
		case 704:
			FlxG.camera.bgColor = -1;
		//midsong static :3
		case 1208 | 1213 | 1215 | 1464 | 1469 |1471:
			FUCK.visible = true; 
		case 1212 | 1214 | 1468 | 1470:
			if(FlxG.save.data.flashing_toggle)
			{
				FUCK.visible = false;
			}
		case 1216 | 1472: 
			FUCK.visible = false;
		case 1728:
			epicBeating = false;
			camGame.removeShader(idk);
			FlxG.camera.bgColor = 0xFFcbcbcb;
		case 1968:
			ogSpidX = dad.x;
		    ogDocX = boyfriend.x;
			dad.x -= 400;
			boyfriend.x += 400;
			FlxTween.tween(dad, {x: ogSpidX}, 1.2, {ease: FlxEase.quintOut});
			FlxTween.tween(boyfriend, {x: ogDocX}, 1.2, {ease: FlxEase.quintOut});
			FlxG.camera.shake(0.002, (Conductor.stepCrochet / 1000) * 16, null, true);
		case 1984:
			FlxG.camera.bgColor = -1;
		// ending
		case 2008:
			camHUD.visible = false;
		case 2032:
			dad.alpha = 0;
			FlxG.camera.shake(0.05, (Conductor.stepCrochet / 1000) * 7, null, true);

		case 2040: // static
		FUCK.visible = true;

		case 2050:
			//FlxTween.tween(fadeout, {alpha: 1}, (Conductor.stepCrochet / 1000) * 20);
			camHUD2.fade(FlxColor.BLACK, 1.9, false);
		
	}
	if (step == 1216) {
		epicBeating = true;
		camGame.addShader(idk);
		FlxG.camera.bgColor = 0xFF3c3c3c;
	}
	if (step == 1472) {
		FlxG.camera.bgColor = -1;
	}
}

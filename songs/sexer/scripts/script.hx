
var pixel = new CustomShader('Shit');
var boom:FlxSprite = new FlxSprite();
boom.frames = Paths.getSparrowAtlas('stages/sanic/epicexplosion');
boom.animation.addByPrefix('boom', "epicexplosion boom", 20, false);
boom.scale.set(5, 5);
boom.updateHitbox();
//boom.x = -400;
//boom.y = 400;

function create() importScript("data/scripts/classicNotes");
function postCreate()
{
    camGame.followLerp = 0;
	camGame.focusOn(FlxPoint.weak(750, 550));
	camGame.addShader(pixel);
	camHUD.addShader(pixel);
	camHUD2.addShader(pixel);
	boom.cameras = [camHUD2];
	add(boom);
	boom.visible = false;
	GameOverSubstate.script = 'data/scripts/gameovers/sexer';

}

function explote(){
	health -= 0.11;
	boom.x = FlxG.random.int(-400, 700);
	boom.y = FlxG.random.int(-400, 400);
	camGame.shake(0.002, 0.3, null, true);
	boom.animation.play('boom', true);
}

function beatHit(beat) {
	switch (beat) {
        case 32:
			boom.visible = true;
		case 312:
			FlxTween.tween(camHUD, {alpha: 0.001}, 0.3);
		case 316:
			boom.screenCenter();
		    boom.animation.play('boom', true);
			camGame.shake(0.005, 1, null, true);

	}
}
gameOverSong = 'docDeath';
retrySFX = 'gameover/doc/deathEnd';
lossSFXName = "gameover/doc/gameOver";
characterName = 'bfdiedoc';
var _static:CustomShader = new CustomShader('tvStatic');
var retry:FlxSprite = new FlxSprite().loadGraphic("images/stages/doc/retry.png");


function create() {
//the static Preparation
    FlxG.camera.bgColor = 0xFF000000;
    FlxG.camera.shake(0.02, 0.5);
	//FlxG.camera.follow(PlayState.instance.bf);
	
	
	//FlxTween.tween(FlxG.camera.scroll, {x: 550, y: 50}, 5, {ease: FlxEase.sineInOut});
	//FlxG.camera.targetOffset.set(550, 50); 
}
function postCreate() {
	//FlxG.camera.followLerp = 0;
	//FlxG.camera.focusOn(FlxPoint.weak(1000, 630));
	//FlxTween.tween(FlxG.camera.scroll, {x: 1620, y: 550}, 1.5, {ease: FlxEase.expoOut});
	camOver = new FlxCamera(0, 0, 960, 720);
	camOver.bgColor = FlxColor.TRANSPARENT;
	FlxG.cameras.add(camOver, false);
	retry.alpha = 0.001;
	retry.cameras = [camOver];
	retry.screenCenter();
	retry.antialiasing = true;
	add(retry);
}

function beatHit(cur:Int) {
	retry.scale.set(1,1);
	FlxTween.tween(retry.scale, {x: 0.9, y: 0.9}, 0.42);
	if(cur != 0) return;
	FlxTween.tween(retry, {alpha: 1}, 1.2);
}

function onEnd(event) {
	camOver.addShader(_static);
}

var time:Float = 0;
function update(elapsed)
{
	_static.iTime = time;
	time += elapsed;
}
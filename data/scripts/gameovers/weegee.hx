characterName = 'weegeegameover';

var spiral:FlxSprite = new FlxSprite();
spiral.frames = Paths.getFrames("stages/weegee/deathspiral");
spiral.scale.set(1.5, 1.5);
spiral.scrollFactor.set(0, 0);
spiral.screenCenter();
spiral.alpha = 0.001;
spiral.antialiasing = true;

function create () { 
	FlxTween.cancelTweensOf(FlxG.camera);
	add(spiral);	
}

function beatHit(cur:Int) {
	if(cur != 0) return;
	FlxTween.tween(spiral, {alpha: 1}, 8);
	FlxTween.tween(FlxG.camera, {zoom: 1}, 25, {ease: FlxEase.sineInOut});
}

function onEnd(event) {
	FlxTween.cancelTweensOf(spiral);
	FlxTween.tween(spiral, {alpha: 0.001}, 0.6);

}

function update(elapsed) {
   spiral.angle -= 0.5;
}
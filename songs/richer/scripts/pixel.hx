function postCreate() {
	// super scuffed, but it works :)
	importScript("data/scripts/lampOil");
	FlxG.camera.follow(PlayState.instance.dad);
	FlxG.camera.targetOffset.set(PlayState.instance.dad.cameraOffset.x, PlayState.instance.dad.cameraOffset.y+30);
	FlxG.camera.snapToTarget();
	mechanicActive = false;
}

function beatHit(beat) {
	switch (beat) {
		case 64:
			FlxTween.tween(stage.getSprite("shop"), {alpha: 0.6}, 1.5, {ease: FlxEase.expoOut});
		case 72:
			stage.getSprite("shop").alpha = 1;
			mechanicActive = true;
		case 324:
			FlxTween.tween(stage.getSprite("shop"), {alpha: 0.6}, 1, {ease: FlxEase.expoOut});
		case 328:
			stage.getSprite("shop").alpha = 1;
		    mechanicActive = false;
		case 352:
			FlxTween.tween(stage.getSprite("shop"), {alpha: 0.6}, 2, {ease: FlxEase.quadOut});
		case 360:
			FlxTween.tween(stage.getSprite("shop"), {alpha: 1}, 1, {ease: FlxEase.expoOut});
			mechanicActive = true;
		case 488:
			mechanicActive = false;
		    FlxTween.tween(stage.getSprite("shop"), {alpha: 0.001}, 2, {ease: FlxEase.quadIn});
		case 492:
			FlxTween.tween(camHUD, {alpha: 0.001}, 2, {ease: FlxEase.quadIn});
			FlxTween.tween(dad, {alpha: 0.001}, 2, {ease: FlxEase.quadIn});
		case 500:
			dad.alpha = 1;
		case 501:
			FlxTween.tween(dad, {alpha: 0.001}, 0.3, {ease: FlxEase.quadIn});

	}
}
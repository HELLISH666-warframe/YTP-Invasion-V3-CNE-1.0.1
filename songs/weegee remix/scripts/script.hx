var offsets = 480;
var rotatOffset = 3;

function postCreate() {
for (i in playerStrums.members) trace(i.x);
for (i in cpuStrums.members) trace(i.x); 
}
function stepHit(step) {
	switch (step) {
        case 512:
			FlxTween.tween(camGame, {angle: rotatOffset}, (Conductor.stepCrochet / 1000) * 16, {ease: FlxEase.sineInOut});
			FlxTween.tween(camHUD, {angle: -rotatOffset}, (Conductor.stepCrochet / 1000) * 16, {ease: FlxEase.sineInOut});
		case 528:
			FlxTween.tween(camGame, {angle: -rotatOffset}, (Conductor.stepCrochet / 1000) * 16, {ease: FlxEase.sineInOut, type: FlxTween.PINGPONG});
			FlxTween.tween(camHUD, {angle: rotatOffset}, (Conductor.stepCrochet / 1000) * 16, {ease: FlxEase.sineInOut, type: FlxTween.PINGPONG});
		case 624:
			FlxTween.cancelTweensOf(camGame);
			FlxTween.cancelTweensOf(camHUD);
			FlxTween.tween(camGame, {angle: 0}, (Conductor.stepCrochet / 1000) * 16, {ease: FlxEase.sineInOut});
			FlxTween.tween(camHUD, {angle: 0}, (Conductor.stepCrochet / 1000) * 16, {ease: FlxEase.sineInOut});
		case 896:
			if(FlxG.save.data.flashing_toggle)
			{
				for (i in playerStrums.members) FlxTween.tween(i, {x: i.x - offsets}, (Conductor.stepCrochet / 1000) * 8, {ease: FlxEase.quadInOut, type: FlxTween.PINGPONG});
				for (i in cpuStrums.members) FlxTween.tween(i, {x: i.x + offsets}, (Conductor.stepCrochet / 1000) * 8, {ease: FlxEase.quadInOut, type: FlxTween.PINGPONG});
			}
		case 1153:
			for (i in playerStrums.members) {
				FlxTween.cancelTweensOf(i);
			}
			for (i in cpuStrums.members) {
				FlxTween.cancelTweensOf(i);
			}
	}
}
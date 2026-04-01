
var healthDrain = false;
function stepHit(step) {
	if (healthDrain) if (step % 2 == 0) health -= 0.009;

}


function beatHit(beat) {
	switch (beat) {
		case 32:
			healthDrain = true;
        case 256:
			camGame.shake(0.002, (Conductor.stepCrochet / 1000) * 32, null, true);
			camHUD.shake(0.003, (Conductor.stepCrochet / 1000) * 32, null, true);
		case 264:
			camGame.shake(0.004, (Conductor.stepCrochet / 1000) * 32, null, true);
			camHUD.shake(0.0055, (Conductor.stepCrochet / 1000) * 32, null, true);
		case 416:
			healthDrain = false;
			//FlxTween.tween(camHUD, {alpha: 0.001}, 0.3);
		case 448:
			camGame.visible = false;
			camHUD.visible = false;
	}
}
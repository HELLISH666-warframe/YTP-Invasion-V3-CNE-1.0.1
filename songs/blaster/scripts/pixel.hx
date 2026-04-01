import funkin.game.PlayState;
import flixel.FlxG;

function postCreate() {
	FlxG.camera.follow(PlayState.instance.dad);
	FlxG.camera.targetOffset.set(750, 175);
	FlxG.camera.snapToTarget();
}
function stepHit(step) {
	switch (step) {
		case 206 | 718 | 846:
		stage.getSprite("bg").alpha = 0.5;
		case 208 | 720 | 848:
		stage.getSprite("bg").alpha = 1;
	}
}
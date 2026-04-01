import funkin.game.PlayState;
import flixel.FlxG;

function postCreate() {
	// super scuffed, but it works :)
	FlxG.camera.follow(PlayState.instance.dad);
	FlxG.camera.targetOffset.set(PlayState.instance.dad.cameraOffset.x, PlayState.instance.dad.cameraOffset.y+30);
	trace(PlayState.instance.dad.scale);
}
import funkin.game.PlayState;
import flixel.FlxG;


function postCreate() {
	camGame.follow(PlayState.instance.dad);
    mario();
}

function center() {
	defaultCamZoom = 0.8;
	camGame.targetOffset.set(350,-60);
	boyfriend.visible = true;
	camGame.snapToTarget();
}
function luigi() {
	defaultCamZoom = 1;
	camGame.targetOffset.set(-20, 0);
	boyfriend.visible = false;
	camGame.snapToTarget();
}
function mario() {
	defaultCamZoom = 1.2;
	camGame.targetOffset.set(720, 50);
	boyfriend.visible = true;
	camGame.snapToTarget();
}

function postUpdate() {
	FlxG.camera.zoom = defaultCamZoom;
}
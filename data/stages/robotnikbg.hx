//function create() { camGame.followLerp = 0; camGame.focusOn(FlxPoint.weak(dad.cameraOffset.x, dad.cameraOffset.y));}

var chromabb = new CustomShader('chromaticAberration');
chromabb.redOff = [0.001, 0];
chromabb.blueOff = [-0.001, 0];

function postCreate() {
	camGame.followLerp = 1;
	GameOverSubstate.script = 'data/scripts/gameovers/robotnik';
	camGame.addShader(chromabb);
	camHUD.addShader(chromabb);
	camHUD2.addShader(chromabb);
}

function onCountdown(event) {
	switch(event.swagCounter) {
		case 1: 
		camGame.followLerp = 0.04;		
	};
}

function beatHit(beat) {
	if (beat % 2 == 0) sng.animation.play('bop', true);
}
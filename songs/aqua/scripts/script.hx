import funkin.backend.MusicBeatState;
MusicBeatState.skipTransIn = MusicBeatState.skipTransOut = true;
function create() PlayState.instance.introLength = 0;

function postCreate() {
	camHUD.visible = false;
	rick.visible = false;
}
function onCountdown(event:CountdownEvent) {
	event.cancel();
}

function stepHit(step) {
	switch (step) {
		case 56:
			camHUD.visible = true;
		case 640:
			rick.visible = true;
			redSquare.visible = false;
		case 1216:
			camHUD.visible = false;
			camMain.bgColor = 1;
			rick.visible = false;
			blueSquare.visible = false;
			slidesActive = false;
			mainTxt.color = FlxColor.WHITE;
			mainTxt.text = "aqua - joker & athengem";
	}
}

function onSongEnd() mainTxt.visible = false;
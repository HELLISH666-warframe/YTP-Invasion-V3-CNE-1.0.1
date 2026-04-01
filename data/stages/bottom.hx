// import funkin.game.PlayState;

function create() {
	GameOverSubstate.script = 'data/scripts/gameovers/weegee';
}

function postCreate() {
	// destroy the weeg mens if we're not in the right song for it
	if (PlayState.SONG.meta.name != "ravioli") {
		PlayState.instance.stage.getSprite("weegeemen").destroy();
		PlayState.instance.stage.stageSprites.remove("weegeemen");
	}
}

function beatHit(beat) {
	if (PlayState.SONG.meta.name == "ravioli")
		weegeemen.animation.play('bop', true);
}

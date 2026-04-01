// import funkin.game.PlayState;

function create() {
    switch (PlayState.SONG.meta.name) {   
        case "firing":
			#if debug trace('goodbye randall fixed....'); #end
		    remove(PlayState.instance.stage.getSprite('stuffRandal'));
		case "lazer":
			#if debug trace('HI RANDALL :DD D'); #end
			remove(PlayState.instance.stage.getSprite('stuff'));
    }
};

function postCreate()
{
	FlxG.camera.bgColor = -1;
	GameOverSubstate.script = 'data/scripts/gameovers/doc';
}
function beatHit(beat) {
	if (beat % 2 == 0) stuffRandal.animation.play('bop', true);
}
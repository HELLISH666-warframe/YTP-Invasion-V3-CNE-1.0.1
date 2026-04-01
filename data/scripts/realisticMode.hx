import funkin.backend.utils.FunkinParentDisabler;

var lq = new CustomShader('Shit');
function postCreate() {
    window.frameRate = 48;
    camGame.addShader(lq);
    camHUD.addShader(lq);
    camHUD2.addShader(lq);
}

function stepHit(step) {
    chance = FlxG.random.int(1, 50);
    if (chance == 1) {
        persistentUpdate = false;
        paused = persistentDraw = true;
        canPause = false;
        openSubState(new ModSubState("customStates/BufferSubstate"));
    }
    if (!canPause) canPause = true;
}
function beatHit(curBeat) {
	if (curBeat > 0) window.frameRate = FlxG.random.int(10, 48);
}  
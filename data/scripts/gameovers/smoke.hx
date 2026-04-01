gameOverSong = 'silence';
retrySFX = null;
lossSFXName = null;

var background:FlxSprite = new FlxSprite().loadGraphic(Paths.image("stages/cdi/smokeGameOver"));
var text:FlxSprite = new FlxSprite().loadGraphic(Paths.image("stages/cdi/smokeGameOvertxt"));
var textflashing:FlxTimer = new FlxTimer();



function create () {
    
	add(background);
	add(text);
}

function postCreate() {
	character.visible = false;
	camOver = new FlxCamera(0, 0, 960, 720);
	camOver.bgColor = FlxColor.BLACK;
	FlxG.cameras.add(camOver, false);
	camOver.fade(FlxColor.BLACK, 0.5, true);
	
	
	for (i in [background, text]) {
	i.setGraphicSize(FlxG.width, FlxG.height);
	i.cameras = [camOver];
	i.screenCenter();
	}
	
	textflashing.loops = 0;
	textflashing.start(0.4, () ->
	{
       if (text.visible) text.visible = false; else
		text.visible = true;
	});
}

function beatHit(beat) {
	if (beat%2==0){
        text.visible = true;
	}
	else if (beat%2 == 1){
		text.visible = false;
	}
}

function onEnd(event) {
    event.cancel();
	camOver.fade(FlxColor.BLACK, 0.4, false, function()
		{
			FlxG.switchState(new PlayState());
		});
			
}
import hxvlc.flixel.FlxVideoSprite;

lossSFXName = null;
gameOverSong = "silence";
retrySFX = null;

var music:FlxSound = FlxG.sound.load(Paths.music("tailDeath"));
music.looped = true;

var video = new FlxVideoSprite(0, 0);
video.load(Assets.getPath(Paths.video("tailblazer-death")));

function postCreate() {
	character.visible = false;
	camOver = new FlxCamera(0, 0, 960, 720);
	camOver.bgColor = FlxColor.BLACK;
	FlxG.cameras.add(camOver, false);
	video.bitmap.onFormatSetup.add(function()
		{
			video.cameras = [camOver];
			video.scale.set(1.5, 1.5);
			video.screenCenter();
		});
	add(video);
	video.play();
	musicTime = new FlxTimer().start(4.5, function(tmr:FlxTimer) music.play());
}

function onEnd(event) {
	event.cancel();
	if (music.playing) music.fadeOut(0.8);
	FlxTween.tween(video, {alpha: 0.001}, 0.8);
	new FlxTimer().start(1.5, function(tmr:FlxTimer)
		{   
			FlxG.switchState(new PlayState());		
		});
}
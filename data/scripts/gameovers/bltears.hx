import hxvlc.flixel.FlxVideoSprite;

lossSFXName = null;
gameOverSong = "silence";
retrySFX = null;

var video = new FlxVideoSprite(0, 0);
video.load(Assets.getPath(Paths.video("bltears-death")));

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
	character.visible = false;
	timeout = new FlxTimer().start(9.7, function(tmr:FlxTimer)
		{
			FlxG.switchState(new PlayState());	
		});
}
function onEnd(event) {
   video.kill();
   event.cancel();
   new FlxTimer().start(0.4, function(tmr:FlxTimer)
	{
	    FlxG.switchState(new PlayState());	
	});
}
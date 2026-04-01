import hxvlc.flixel.FlxVideoSprite;

var video = new FlxVideoSprite(0, 0);
video.load(Assets.getPath(Paths.video("creditsVideo")));

function postCreate () {
	FlxG.mouse.visible = false;
	FlxG.sound.music.stop();
	video.bitmap.onFormatSetup.add(function()
		{
			video.scale.set(1.5, 1.5);
			video.screenCenter();
		});
	add(video);
	video.play();
	videotime = new FlxTimer().start(72, () ->
	{
		video.kill();
		skipTransition = whiteTransition = false;
		FlxG.switchState(new MainMenuState());
	});
}
function update() {
	if(controls.ACCEPT || controls.BACK){
		video.kill();
		whiteTransition = false;
		FlxG.switchState(new MainMenuState());
	}
}
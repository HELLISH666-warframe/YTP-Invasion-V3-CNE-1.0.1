import hxvlc.flixel.FlxVideoSprite;
FlxG.save.data.daweegeeCursedMenu = true;

var video = new FlxVideoSprite(0, 0);
video.load(Assets.getPath(Paths.video("STREETMAGIC")));

function postCreate () {
	//FlxG.sound.music.stop();
	skipTransition = true;
    FlxG.mouse.visible = false;
	video.bitmap.onFormatSetup.add(function()
		{
			video.scale.set(1.5, 1.5);
			video.screenCenter();
		});
	add(video);
	video.play();
	videotime = new FlxTimer().start(50, () ->
	{
		video.kill();
		FlxG.switchState(new TitleState());
	});
	trace(FlxG.save.data.hatenaDone + FlxG.save.data.graspDone+ "menucursed? "+FlxG.save.data.daweegeeCursedMenu);
}
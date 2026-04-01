allowGitaroo = false;
static var camHUD2:FlxCamera;
camHUD2 = new FlxCamera(0, 0, 960, 720);
camHUD2.bgColor = FlxColor.TRANSPARENT;
static var newRatingsRVisible = true;

function create() {
	FlxG.mouse.visible = false;
	newRatingsRVisible = true;
	if (FlxG.save.data.botplay_toggle)
		importScript("data/scripts/Botplay");
	if (FlxG.save.data.realmode) {
		importScript("data/scripts/realisticMode");
		FlxG.save.data.realmode = false;
	}
}

function postCreate() {
	remove(healthBarBG);
	insert(members.indexOf(iconP1), healthBarBG);
	add(healthBarBG);
	FlxG.cameras.add(camHUD2, false);
	PlayState.instance.introSprites.cameras = [camHUD2];
}

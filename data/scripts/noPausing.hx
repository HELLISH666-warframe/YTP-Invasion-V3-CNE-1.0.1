var no:FlxSound = FlxG.sound.load(Paths.sound("menu/codeWrong"));

canPause = false;
function update(elapsed) {
	if (controls.BACK || FlxG.keys.justPressed.ENTER) {
		no.play(true);
		trace("NO!!!!");
	}
}

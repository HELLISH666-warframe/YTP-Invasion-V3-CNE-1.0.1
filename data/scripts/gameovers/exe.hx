characterName = 'dead-rosen';
lossSFXName = "gameover/exe/gameOver";
gameOverSong = 'exeDeath';
//retrySFX = 'gameover/exe/deathEnd';
var enterSound:FlxSound = FlxG.sound.load(Paths.sound("gameover/exe/deathEnd"));
function onEnd(event) {
	event.cancel();
	FlxG.sound.music.stop();
	enterSound.play(true);
	FlxG.camera.fade(FlxColor.WHITE, 0.3, false);
	new FlxTimer().start(2.0, function(tmr:FlxTimer)
		
		{
			FlxG.camera.visible = false;
			FlxG.switchState(new PlayState());	
		});


}
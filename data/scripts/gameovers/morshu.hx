gameOverSong = 'silence';
retrySFX = 'cdi/deathEnd';
lossSFXName = null;
var enterSound:FlxSound = FlxG.sound.load(Paths.sound("cdi/deathEnd"));
var deathSound:FlxSound = FlxG.sound.load(Paths.sound("cdi/morshuDeath"));

var gameoverSprite:FlxSprite = new FlxSprite();
gameoverSprite.frames = Paths.getFrames("stages/cdi/morshu-gameover");
gameoverSprite.animation.addByPrefix("death", "richer game over gameover", 24, false);
gameoverSprite.animation.addByPrefix("enter", "richer game over retry", 24, false);
gameoverSprite.scale.set(3.2, 3.2);
gameoverSprite.updateHitbox();
gameoverSprite.screenCenter();

function create () {
    
	add(gameoverSprite);
	gameoverSprite.animation.play('death');
}

function postCreate() {
	character.visible = false;
	camOver = new FlxCamera(0, 0, 960, 720);
	camOver.bgColor = FlxColor.BLACK;
	FlxG.cameras.add(camOver, false);
	gameoverSprite.cameras = [camOver];
	deathSound.play(true);
}

function onEnd(event) {
    event.cancel();
	FlxTween.cancelTweensOf(gameoverSprite);
	if (deathSound.playing) deathSound.stop();
	enterSound.play(true);
	gameoverSprite.animation.play('enter', true);
	trace("entere");
	new FlxTimer().start(2.2, function(tmr:FlxTimer)
		{
            
			camOver.fade(FlxColor.BLACK, 0.3, false, function()
				{
					FlxG.switchState(new PlayState());
				});
			
		});

}
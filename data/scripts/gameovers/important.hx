gameOverSong = 'silence';
lossSFXName = null;
retrySFX = 'gameover/yee/deathEnd';

var importantDeath:FlxSprite = new FlxSprite().loadGraphic("images/stages/yee/tragedy.png");
//importantDeath.scrollFactor.set(0, 0);
importantDeath.setGraphicSize(FlxG.width, FlxG.height);
importantDeath.screenCenter();

function create () {
    
	add(gameoverSprite);
	gameoverSprite.animation.play('loop');
}

function postCreate() {
	character.visible = false;
	camOver = new FlxCamera(0, 0, 960, 720);
	camOver.bgColor = FlxColor.BLACK;
	FlxG.cameras.add(camOver, false);
	importantDeath.cameras = [camOver];
	add(importantDeath);
}

function onEnd(event) {
	camOver.fade(FlxColor.BLACK, 2, false);
}
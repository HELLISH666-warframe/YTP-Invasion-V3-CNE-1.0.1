import flixel.FlxG;
import funkin.game.PlayState;

camXD = new FlxCamera(0, 0, 960, 720);
camXD.bgColor = FlxColor.TRANSPARENT;
FlxG.cameras.add(camXD, false);
var ding:FlxSound;
ding = FlxG.sound.load(Paths.sound("gamesin"));
var sinTotal = 0;
var notheyDoNot = new FlxSprite(200, 660);

var bowser:FlxSprite = new FlxSprite();
bowser.frames = Paths.getFrames("stages/cdi/bowser");
bowser.animation.addByPrefix("laugh", "bowser haha", 10, false);
bowser.scale.set(3.8, 3.8);
bowser.scrollFactor.set(0, 0);
bowser.screenCenter();

notheyDoNot.loadGraphic(Paths.image("stages/cdi/BREAD"));
notheyDoNot.cameras = [camXD];
notheyDoNot.visible = false;

function create()
{
	importScript('data/scripts/cdi');
	style = 'mario';
	GameOverSubstate.script = 'data/scripts/gameovers/smoke';
}
function postCreate()
{
	lmao = [
		PlayState.instance.healthBar,
		PlayState.instance.healthBarBG,
		PlayState.instance.iconP1,
		PlayState.instance.iconP2,
		PlayState.instance.scoreTxt,
		PlayState.instance.accuracyTxt,
		PlayState.instance.missesTxt
	];
	for (i in lmao)
		i.visible = false;
	FlxG.camera.bgColor = 0xffcc9999;
	bowser.visible = false;
	add(bowser);
	
	barTop = new FlxSprite(0, 0).makeSolid(FlxG.width, 100, 0xFF000000);
	barBot = new FlxSprite(0, 620).makeSolid(FlxG.width, 100, 0xFF000000);
	barTop.alpha = 0.5;
	barBot.alpha = 0.5;
	(sinCount = new FlxText(140, 0, 0, "000", 30));
	sinCount.setFormat(Paths.font('soretro.ttf'), 48, 0xFFFFFFFF);
	(sinCountTitle = new FlxText(20, 50, 0, "GAME SIN COUNTER", 30));
	sinCountTitle.setFormat(Paths.font('soretro.ttf'), 24, 0xFFFFFFFF);

	(sinTimer = new FlxText(540, 0, 0, "00:00:00", 30));
	sinTimer.setFormat(Paths.font('soretro.ttf'), 48, 0xFFFFFFFF);
	(sinTimerTitle = new FlxText(560, 50, 0, "GAME SIN TIMER", 30));
	sinTimerTitle.setFormat(Paths.font('soretro.ttf'), 24, 0xFFFFFFFF);
	
	for (i in [barTop, barBot, sinCount, sinCountTitle, sinTimer, sinTimerTitle, notheyDoNot]) {
		i.cameras = [camXD];
		i.scrollFactor.set(0, 0);
		add(i);
	}
	PlayState.instance.comboGroup.visible = false;
	for (i in playerStrums.members) {
		FlxTween.cancelTweensOf(i);
		i.alpha = 1;
		if (downscroll) i.y = 5; else i.y = 100;
	}
}
function sinAdd()
{
	sinTotal += 1;
	ding.play(true);
	if (sinCount != null)
		sinCount.text = sinTotal;
	switch (sinCount.text.length)
	{
		case 1:
			sinCount.text = "00" + sinCount.text;
		case 2:
			sinCount.text = "0" + sinCount.text;
	}

}
function onPlayerMiss(event:NoteHitEvent)
{
    health = 1;
	sinAdd();
}
function update(elapsed:Float) {
    if (sinTimer != null) {
        var timeAdding = Std.int((Conductor.songPosition) / 1000);
        var seconds = CoolUtil.addZeros(Std.string(timeAdding % 60), 2);
        var minutes = Std.int(timeAdding / 60);
        sinTimer.text = "00:0"+ minutes + ":" + seconds;

		if (sinTotal > 32) health = -1;
    }
}
function stepHit(step)
	{
		switch (step)
		{
			case 256:
				bowser.visible = true;
				bowser.animation.play('laugh');
			case 288:
				bowser.visible = false;
				bowser.destroy();
			case 916:
				dad.alpha = 0.0001;
				bg.visible = false;
			case 1030:
				if(FlxG.save.data.subtitles_toggle) notheyDoNot.visible = true;
			case 1056:
				dad.alpha = 1;
				bg.visible = true;
				sinAdd();
				if(FlxG.save.data.subtitles_toggle) notheyDoNot.visible = false;
			case 1440:
				camGame.visible = false;
				camHUD.visible = false;
		}
	}
	

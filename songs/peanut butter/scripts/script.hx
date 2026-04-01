import flixel.util.FlxColor;
import flixel.text.FlxText;
import flixel.text.FlxTextBorderStyle;
import flixel.text.FlxTextAlign;

var text1:FlxText;
var text2:FlxText;

function postCreate() {
	stage.getSprite("floor").visible = false;
	gf.alpha = 0.001;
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
	newRatingsRVisible = false;

	text1 = new FlxText(0, 0, 0, "Peanut Butter\nJelly Time Rap\nBattle!!!", 12);
	text2 = new FlxText(0, 0, 0, "Song: Peanut Butter\nArtist: DPZ and AthenGem", 12);

	for (text in [text1, text2]) {
		text.setFormat(Paths.font('micross.ttf'), 100);
		text.scrollFactor.set(0, 0);
		text.alignment = FlxTextAlign.CENTER;
		text.screenCenter();
		text.updateHitbox();
		text.antialiasing = true;
		text.alpha = 0.001;
		insert(members.indexOf(dad), text);
	}
	text1.borderStyle = FlxTextBorderStyle.SHADOW;
	text1.borderSize = 2.6;
	text1.borderColor = 0x7D000000;
	text1.y -= 120;
	text2.y += 120;
	text2.scale.set(0.5, 0.5);

	originalIconP2Y = iconP2.y;
}

var silly = false;
var cameraAngles = false;

var originalIconP2Y:Float;

function stepHit(step) {
	if (silly) {
		if (downscroll) {
			if (step % 4 == 0)
				FlxTween.tween(iconP2, {y: originalIconP2Y - 15}, 0.2, {ease: FlxEase.linearOut});
			if (step % 4 == 2)
				FlxTween.tween(iconP2, {y: originalIconP2Y + 15}, 0.2, {ease: FlxEase.sineIn});
		} else {
			if (step % 4 == 0)
				FlxTween.tween(iconP2, {y: originalIconP2Y + 15}, 0.2, {ease: FlxEase.linearOut});
			if (step % 4 == 2)
				FlxTween.tween(iconP2, {y: originalIconP2Y - 15}, 0.2, {ease: FlxEase.sineIn});
		}
	}
	switch (step) {
		case 8:
			FlxTween.tween(text1, {alpha: 1}, 1.25);
		case 14:
			FlxTween.tween(text2, {alpha: 1}, 1.25);
		case 44:
			FlxTween.tween(text1, {alpha: 0.001}, 1.25);
			FlxTween.tween(text2, {alpha: 0.001}, 1.25);
		case 64:
			silly = true;
			stage.getSprite("floor").visible = true;
			gf.alpha = 1;
			for (i in lmao)
				i.visible = true;
			newRatingsRVisible = true;
			for (text in [text1, text2])
				text.destroy;
			health = 1;
		case 576:
			cameraAngles = true;
		case 640:
			cameraAngles = false;
		case 1344:
			FlxG.camera.bgColor = 0xFF104080;
			stage.getSprite("floor").visible = false;
			gf.alpha = 0.001;
			for (i in lmao)
				i.visible = false;
			newRatingsRVisible = false;
		case 1350:
			FlxTween.tween(camHUD, {alpha: 0.001}, 0.2);
	}
}

function beatHit(beat) {
	if (silly) {
		if (beat % 2 == 0)
			iconP2.flipX = true;
		if (beat % 2 == 1)
			iconP2.flipX = false;
	}
	if (cameraAngles) {
		if (beat % 2 == 0)
			camHUD.angle = -2;
		if (beat % 2 == 1)
			camHUD.angle = 2;
	} else
		camHUD.angle = 0;
}

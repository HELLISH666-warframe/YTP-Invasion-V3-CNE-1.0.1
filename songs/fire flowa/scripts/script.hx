
var speechbubble = new FlxSprite(0, 180).loadGraphic(Paths.image("stages/malleo/speech"));
speechbubble.scale.set(5.5, 5.5);
speechbubble.updateHitbox();
speechbubble.visible = false;
var pixoMode = false;
var rotato = false;


function postCreate () {
	lmao = [
		PlayState.instance.healthBar,
		PlayState.instance.healthBarBG,
		//PlayState.instance.iconP1,
		//PlayState.instance.iconP2,
		PlayState.instance.scoreTxt,
		PlayState.instance.accuracyTxt,
		PlayState.instance.missesTxt
	];
	add(speechbubble);
}

function beatHit(beat) {

	if (rotato) {

		if (beat%2==0){
			FlxG.camera.angle = -1.2;
			camHUD.angle = -1.8;
		}
		else if (beat%2 == 1){
			FlxG.camera.angle = 1.2;
			camHUD.angle = 1.8;
		}
	}
}
function rotateYes() rotato = true;
function rotateNo() rotato = false;
function stepHit(step) 
{
	switch (step) 
	{	
		case 894:
			pixoMode = true;
			camGame.visible = false;
		case 896 | 1552:
		    for (i in lmao) i.visible = false;
		    newRatingsRVisible = false;
			camGame.visible = true;
		case 1148:
			camGame.visible = false;
			camHUD.visible = false;
		    pixoMode = false;
			for (i in lmao) i.visible = true;
			newRatingsRVisible = true;
		case 1152:
		    camGame.visible = true;
		    camHUD.visible = true;
		case 1280:
			camGame.visible = false;
		case 1296:
			camGame.visible = true;
		case 1550:
			pixoMode = true;
		case 1820:
			FlxTween.tween(camHUD, {alpha: 0.001}, 1.5);
		case 1829:
			//dad.flipX = true;
			speechbubble.visible = true;
		    dad.playAnim("walking");
			FlxTween.tween(dad, {x: -1700}, 3.7);
		case 1872:
			camGame.fade(FlxColor.BLACK, 3);
			
    }
    }
function postUpdate(elapsed) if (pixoMode) camZooming = false;
function update(elapsed) {
	FlxG.camera.angle = lerp(FlxG.camera.angle, 0, .1);
    camHUD.angle = lerp(camHUD.angle, 0, .1);
	speechbubble.x = dad.x+280;
}
    
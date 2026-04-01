var rainbow:CustomShader;

myBoi = strumLines.members[2].characters[0].x;
strumLines.members[2].characters[0].x = -1100;

noComeBack = dad.x;
pls = dad.y;

var boom:FlxSprite = new FlxSprite(100, 200);
boom.frames = Paths.getSparrowAtlas('stages/sanic/epicexplosion');
boom.animation.addByPrefix('boom', "epicexplosion boom", 24, false);
boom.animation.play('boom');
boom.scale.x = 5;
boom.scale.y = 5;

function postCreate() {
    if (FlxG.save.data.flashing_toggle)
    {
    camGame.followLerp = 1;
    }
    rainbow = new CustomShader('rainbow');
    strumLines.members[2].characters[0].scrollFactor.set(2.32, 1.2);
}

function stepHit()
{
    if (curStep == 1349)
    {
        FlxTween.tween(strumLines.members[2].characters[0], {x: -1400}, 0.6, {ease: FlxEase.quintOut});
    }
}

var time:Float = 0;
var rainbowActive = false;
function update(elapsed)
{
	if (rainbowActive) {
	  rainbow.iTime = time;
	  time += elapsed*4;
	}
}

function beatHit(beat)
{
    switch (beat)
	{
        case 164:
            FlxTween.tween(strumLines.members[2].characters[0], {x: myBoi + 180}, 1.2, {ease: FlxEase.quadOut});
        case 168:
            FlxTween.tween(dad, {x: 1500}, 0.5, {ease: FlxEase.linear});
            FlxTween.tween(dad, {y: -1000}, 0.5, {ease: FlxEase.linear});
            FlxTween.tween(dad, {angle: 200}, 0.5, {ease: FlxEase.linear});
            insert(members.indexOf(strumLines.members[2].characters[0]), boom);
		case 172:
            remove(boom);
        case 240:
            if (FlxG.save.data.flashing_toggle)
            {
                camGame.addShader(rainbow);
                rainbowActive = true;
            }
        case 304:
            rainbowActive = false;
            camGame.removeShader(rainbow);
        case 334:
            dad.x = 1500;
            dad.y = pls;
            dad.angle = 0;
            dad.visible = true;
        case 337:
            FlxTween.tween(dad, {x: noComeBack + 50}, 0.7, {ease: FlxEase.elasticOut});
        case 402:
            strumLines.members[2].characters[0].x = -1000;
            FlxTween.tween(strumLines.members[2].characters[0], {x: myBoi + 50}, 0.6, {ease: FlxEase.sineOut});
        case 468:
            if (FlxG.save.data.flashing_toggle)
            {
                camGame.addShader(rainbow);
                rainbowActive = true;
                camHUD.shake(0.002, 22, null, true);
            }
        case 536:
            camHUD.visible = false;
            camGame.visible = false;

    }
}
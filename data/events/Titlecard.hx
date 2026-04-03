import flixel.text.FlxText;
import flixel.text.FlxTextBorderStyle;
// import Apology;

var text:FlxText;

function postCreate() {
	text = new FlxText(0, 0, 0, "oewrhin", 12);
	text.setFormat(Paths.font('micross.ttf'), 85,text.color,'center',FlxTextBorderStyle.SHADOW,0x7D000000);

	text.cameras = [camHUD2];
	text.antialiasing = true;
	text.borderSize = 2.5;

	text.updateHitbox();

	text.scale.set(0.001, 0.001);
	text.alpha = 0.001;
	add(text);
	trace(text.color);//=16777215;
}

function onEvent(_) {
	if (_.event.name == "Titlecard") {
	
		text.text = _.event.params[0] + '\n(' + "by " + _.event.params[1] + ')';
		text.screenCenter();
	
		text.angle = 360 * 4;

		FlxTween.tween(text, {
			angle: 0,
			alpha: 1,
			"scale.x": 0.8,
			"scale.y": 0.8
		}, 1.25, {ease: FlxEase.linear, onComplete: postSPEEEEEEEEEEEEN});
	}
}

import flixel.util.FlxTimer;

function postSPEEEEEEEEEEEEN()
{
	new FlxTimer().start(2, () ->
	{
		FlxTween.tween(text, {
			alpha: 0
		}, 1, {
			ease: FlxEase.linear,
			onComplete: function()
			{
				text.destroy();
				remove(text);
			}
		});
	});
}


//this is to disable the script (temporary)
function postCreate () disableScript();


var heywait = FlxG.game.x;
function beatHit(beat)
{
	switch (beat)
	{
		case 428 | 444 | 460 | 476:
			FlxTween.tween(camGame, {y: 0}, 1, {ease: FlxEase.cubeOut});
			FlxTween.tween(camHUD, {y: 0}, 1, {ease: FlxEase.cubeOut});
			FlxTween.tween(FlxG.game, {rotation: 1.5}, 1, {ease: FlxEase.cubeOut});
		case 432 | 448 | 464 | 480:
			FlxTween.tween(camGame, {y: 25}, 1, {ease: FlxEase.cubeOut});
			FlxTween.tween(camHUD, {y: 25}, 1, {ease: FlxEase.cubeOut});
			FlxTween.tween(FlxG.game, {rotation: 0}, 1, {ease: FlxEase.cubeOut});
		case 436 | 452 | 468:
			FlxTween.tween(camGame, {y: 47.5}, 1, {ease: FlxEase.cubeOut});
			FlxTween.tween(camHUD, {y: 47.5}, 1, {ease: FlxEase.cubeOut});
			FlxTween.tween(FlxG.game, {rotation: -1.5}, 1, {ease: FlxEase.cubeOut});
		case 440 | 456 | 472:
			FlxTween.tween(camGame, {y: 49}, 1, {ease: FlxEase.cubeOut});
			FlxTween.tween(camHUD, {y: 49}, 1, {ease: FlxEase.cubeOut});
			FlxTween.tween(FlxG.game, {rotation: 0}, 1, {ease: FlxEase.cubeOut});

		case 484:
			FlxTween.tween(camGame, {y: 47.5}, 0.4, {ease: FlxEase.quadOut});
			FlxTween.tween(camHUD, {y: 47.5}, 0.4, {ease: FlxEase.quadOut});
			FlxTween.tween(FlxG.game, {rotation: -1.5}, 0.4, {ease: FlxEase.quadOut});
		case 486:
			FlxTween.tween(camGame, {y: 49}, 0.4, {ease: FlxEase.quadOut});
			FlxTween.tween(camHUD, {y: 49}, 0.4, {ease: FlxEase.quadOut});
			FlxTween.tween(FlxG.game, {rotation: 0}, 0.4, {ease: FlxEase.quadOut});
		case 488:
			FlxTween.tween(camGame, {y: 175}, 1.456, {ease: FlxEase.quartIn});
			FlxTween.tween(camHUD, {y: 175},  1.456, {ease: FlxEase.quartIn});
			FlxTween.tween(FlxG.game, {rotation: 35}, 1.456, {ease: FlxEase.quartIn});
			//FlxTween.tween(FlxG.game, {x: heywait + 475}, 1.456, {ease: FlxEase.quartIn});
			FlxTween.tween(camGame, {zoom: 1}, 1.456, {ease: FlxEase.quadOut, onUpdate: function(value) {defaultCamZoom = FlxG.camera.zoom;}});
		case 492:
			FlxTween.tween(camGame, {y: 0}, 1, {ease: FlxEase.cubeOut});
			FlxTween.tween(camHUD, {y: 0},  1, {ease: FlxEase.cubeOut});
			FlxTween.tween(FlxG.game, {rotation: 0}, 1, {ease: FlxEase.cubeOut});
			//FlxTween.tween(FlxG.game, {x: heywait}, 1, {ease: FlxEase.cubeOut});
			FlxTween.tween(camGame, {zoom: 0.6}, 3, {ease: FlxEase.quadOut, onUpdate: function(value) {defaultCamZoom = FlxG.camera.zoom;}});
			
	}
}
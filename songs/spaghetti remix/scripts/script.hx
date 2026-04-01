var offsets = 20;

function beatHit(beat) {
	switch (beat) {
        case 224:
			for (i in playerStrums.members) FlxTween.tween(i, {x: i.x + offsets}, (Conductor.stepCrochet / 1000) * 4, {ease: FlxEase.quadInOut});
			for (i in cpuStrums.members) FlxTween.tween(i, {x: i.x + offsets}, (Conductor.stepCrochet / 1000) * 4, {ease: FlxEase.quadInOut});
		case 225:
			for (i in playerStrums.members) FlxTween.tween(i, {x: i.x - offsets*2}, (Conductor.stepCrochet / 1000) * 4, {ease: FlxEase.quadInOut, type:FlxTween.PINGPONG});
			for (i in cpuStrums.members) FlxTween.tween(i, {x: i.x - offsets*2}, (Conductor.stepCrochet / 1000) * 4, {ease: FlxEase.quadInOut, type:FlxTween.PINGPONG});
		case 287:
			for (i in playerStrums.members) {
				FlxTween.cancelTweensOf(i);
				//FlxTween.tween(i, {x: i.x + offsets}, (Conductor.stepCrochet / 1000) * 4, {ease: FlxEase.quadInOut});
			}
			for (i in cpuStrums.members) {
				FlxTween.cancelTweensOf(i);
				//FlxTween.tween(i, {x: i.x + offsets}, (Conductor.stepCrochet / 1000) * 4, {ease: FlxEase.quadInOut});
			}
	}
}
var bounce = false;
var intensity = 10;

function onEvent(_) {
   if (_.event.name == "Bouncy HUD") {
     bounce = _.event.params[0];
     intensity = _.event.params[1];
   }
}

function stepHit() {
    if (bounce){
      if (curStep % 4 == 0) {
          FlxTween.tween(camHUD, {y: 0}, 0.2, {ease: FlxEase.circOut});
      }
      if (curStep % 4 == 2) {
          FlxTween.tween(camHUD, {y: (downscroll ? -intensity : intensity)}, 0.2, {ease: FlxEase.sineIn});
      }
    }
}
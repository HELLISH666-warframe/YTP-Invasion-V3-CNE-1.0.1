gameOverSong = 'sanicDeath';
characterName = 'sanicgameover';
lossSFXName = "sanic/sanic-death";
retrySFX = "sanic/sanic-retry";

function onEnd(event) {
    FlxTween.cancelTweensOf(FlxG.camera);
    FlxTween.tween(FlxG.camera, {zoom: FlxG.camera.zoom+0.3}, 5);
    trace("yoooo");
}
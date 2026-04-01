import funkin.game.ComboRating;


function create() comboRatings = [
	new ComboRating(0, "F", 0xFF006c7d),
	new ComboRating(0.5, "D", 0xFF00938F),
	new ComboRating(0.7, "C", 0xFF03e4b6),
	new ComboRating(0.8, "B", 0xFF22d39b),
	new ComboRating(0.85, "A", 0xFF2DCD7A),
	new ComboRating(0.95, "S", 0xFF94fa69),
	new ComboRating(1, "S++", 0xFF73fc8e),
];


function postCreate()
{
	sky2.visible = false;
	backpillars.visible = false;
	lightning1.visible = false;
	ground2.visible = false;
	sphere.visible = false;
	hypneegee.visible = false;

	frontpillar.visible = false;
	overlay2.visible = false;
	lightning2.visible = false;
	lightning3.visible = false;
	hypneegeeBeat = FlxG.random.int(4, 176);
	trace("hypneegee on "+hypneegeeBeat);
}

function beatHit(beat)
{
    if (PlayState.SONG.meta.name == "losing grasp") {
	lightningChance = FlxG.random.int(1, 15);
	if (lightningChance == 5) {
		lightning1.animation.play('strike1');

	}
	if (lightningChance == 10) {
		lightning2.animation.play('strike2');

	}
	if (lightningChance == 15) {
		lightning3.animation.play('strike3');
	}

	switch (beat)
	{
		case 176:
			for (i in [sky, cliffs]) FlxTween.color(i, 3, FlxColor.WHITE, 0xFF73aaa8);
		case 192:
		    sky.destroy();
		    cliffs.destroy();
		    hypneegee.destroy();
			ground.destroy();
		    overlay.destroy();
		    
		    sky2.visible = true;
			backpillars.visible = true;
			lightning1.visible = true;
			ground2.visible = true;
			sphere.visible = true;
			
			frontpillar.visible = true;
			overlay2.visible = true;
			lightning2.visible = true;
			lightning3.visible = true;
	}
	if (beat == hypneegeeBeat) {
		hypneegee.visible = true;
		hypneegee.animation.play('appear');	
	}
  }
}
import funkin.game.PlayState;
import flixel.FlxG;
camXD = new FlxCamera(0, 0, 960, 720);
camXD.bgColor = FlxColor.TRANSPARENT;
FlxG.cameras.add(camXD, false);


var titleCard = new FlxSprite(0, 0);
titleCard.loadGraphic("images/stages/funkmix/titlecard.png");
titleCard.scale.set(3, 3);
titleCard.cameras = [camXD];
titleCard.screenCenter(FlxAxes.X);
titleCard.y = 875;
add(titleCard);
trace(titleCard.y);
// y is 283

function stepHit(step)
	{
		switch (step)
		{
			case 0:
            FlxTween.tween(titleCard, {y: 284}, 1.2);
            case 48:
            FlxTween.tween(titleCard, {y: 875}, 1.2, {
		    onComplete: function()
			{
				titleCard.destroy();
			}
		});
		}
	}
	

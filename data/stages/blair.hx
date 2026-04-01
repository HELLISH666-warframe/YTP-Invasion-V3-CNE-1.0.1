import flixel.addons.display.FlxBackdrop;
public var pattern = new FlxBackdrop(Paths.image("stages/blair/pattern"), FlxAxes.XY);
var vhs:CustomShader = new CustomShader("VHS");

function postCreate()
{
	
	pattern.velocity.set(-170, -170);
	//pattern.antialiasing = false;
	pattern.scale.set(3, 3);
	insert(members.indexOf(light), pattern); 
	//add(pattern);


	camGame.followLerp = 0;
	camGame.focusOn(FlxPoint.weak(500, 150));
	strumLines.members[0].characters[0].x -= 55;
	strumLines.members[0].characters[0].color = FlxColor.BLACK;
	strumLines.members[0].characters[0].alpha = 0.5;
	watermark.cameras = [camHUD2];

	pattern.visible = false;
	//camGame.addShader(vhs);

	
}
function beatHit(beat) {
	pattern.alpha = 0.5;
	FlxTween.tween(pattern, {alpha: 0.15}, 0.4);

}

var time:Float = 0;
function update(elapsed)
{
	vhs.iTime = time;
	time += elapsed;
}

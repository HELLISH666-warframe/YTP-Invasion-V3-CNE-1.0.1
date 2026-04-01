import flixel.addons.display.FlxBackdrop;

var chromabb = new CustomShader('chromaticAberration');
chromabb.redOff = [0.001, 0];
chromabb.blueOff = [-0.001, 0];

var bobombs:FlxSprite = new FlxSprite();
//-650
bobombs.frames = Paths.getFrames("stages/smb3/bgbobomb");
bobombs.animation.addByPrefix("bomb1", "bg bobomb 1", 24, true);
bobombs.animation.addByPrefix("bomb2", "bg bobomb 2", 24, true);
bobombs.scale.set(0.55, 0.55);
bobombs.scrollFactor.set(0.6, 0.6);
bobombs.visible = false;


function postCreate() {
	
	camGame.addShader(chromabb);
	camHUD.addShader(chromabb);
	camHUD2.addShader(chromabb);
	
	clouds = new FlxBackdrop(Paths.image("stages/smb3/clouds"), FlxAxes.X);
	clouds.velocity.set(-1500, 0);
	clouds.scale.set(0.8, 0.8);
	clouds.scrollFactor.set(0.3, 0.3);
	clouds.y = -360;
	insert(members.indexOf(dad), clouds); 
	insert(members.indexOf(dad), bobombs); 

	GameOverSubstate.script = 'data/scripts/gameovers/tailblazer';
	
}

function bombShoot() {
	if (bobombs.visible) return;
	bombType = FlxG.random.bool();
	if (bombType) bobombs.animation.play("bomb1", true); else bobombs.animation.play("bomb2", true);
	bobombs.x = -900;
	bobombs.y = FlxG.random.int(-660, 660);
	bobombs.visible = true;
	FlxTween.tween(bobombs, {x: 1900}, 0.85, {
		onComplete: function() bobombs.visible = false
	});
    trace("wawa");
}

function stepHit(step) {
	bombChance = FlxG.random.int(1, 30);
	if (bombChance == 1) bombShoot();
}
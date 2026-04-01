import flixel.effects.particles.FlxTypedEmitter;
import flixel.effects.particles.FlxParticle;

var pixil:CustomShader = new CustomShader("pixel");
var hai = 0.1;
var pixiling = false;
var snow:FlxTypedEmitter;
var pengChance = FlxG.random.int(1, 15);
if (pengChance == 1) trace("hello Penguin ! : ]");

//var paus = false;

//play pixil platformer - abyss

function create() FlxG.camera.followLerp = 1;
function postCreate()
{
	mimbg.visible = false;
	penguin.visible = false;
	FlxG.camera.followLerp = 0.04;

	snow = new FlxTypedEmitter(-600, -250, 300);
	snow.width = FlxG.width * 2.2;
	snow.velocity.set(-80, 200, -200, 600);
	snow.launchMode = false;
	snow.lifespan.set(0);
	snow.scale.set(0.8, 0.8, 1.2, 1.2);
	snow.angle.set(0, 359);
	snow.start(false, 0.15);
	add(snow);
	for (i in snow) i.visible = false;
	for (i in 0...300) {
		var p = new FlxParticle();	
		p.loadGraphic(Paths.image("stages/malleo/snow"));
		p.scrollFactor.set(1.2, 1.2);
		snow.add(p);
	}
	//makes the cam go faster at the start so u dont see the bg cut off at the top
	
}

function update(elapsed) 
{

	//when mosaic is happening increase value by 0.5 every frame
	if(curCameraTarget == 1) penguin.flipX = true; else penguin.flipX = false;
	if (pixiling)
	{
		hai += 0.5;
		pixil.data.pixelSize.value = [hai];
	}
}

function stimpyImPiiiixiling() //do the mosaic thing
{
	if (FlxG.save.data.flashing_toggle)
	{
		pixiling = true;
		camGame.addShader(pixil);
		camHUD.addShader(pixil);
		pixil.data.pixelSize.value = [0.1]; //value has to have square brackets lol
	}
}

function byePixil() //stop the mosaic thing
{
	camGame.removeShader(pixil);
	camHUD.removeShader(pixil);
	pixiling = false;
	hai = 0.1;
}

function beatHit(beat)
{
	if (pengChance == 1) {
		if (beat % 2 == 0) penguin.animation.play('bop', true);
	}
	switch (beat)
	{
		case 1:
			
		case 39:
			stimpyImPiiiixiling();
		case 40:
			byePixil();
		case 71:
			stimpyImPiiiixiling();
		case 72:
			byePixil();
		case 224 | 388:
			malleobg.visible = false;
		    mimbg.visible = true;
			if (pengChance == 1) penguin.visible = true;
			malleooverlay.visible = false;
			malleofg.visible = false;
			remove(snow);
			camGame.followLerp = 0;
			if (downscroll) camGame.focusOn(FlxPoint.weak(358, 652)); else camGame.focusOn(FlxPoint.weak(358, 303));
			defaultCamZoom = 0.5;
			FlxG.camera.zoom = defaultCamZoom;

		case 287:
		    defaultCamZoom = 0.62;
		    malleobg.visible = true;
			mimbg.visible = false;
			if (pengChance == 1) penguin.visible = false;
			malleooverlay.visible = true;
			malleofg.visible = true;
			insert(members.indexOf(dad)+2, snow);
			camGame.followLerp = 1;
		case 288:
			camGame.followLerp = 0.04;
		case 420 | 424 | 428 | 432 | 436 | 440 | 444 | 448:
			mimbg.alpha -= 0.1;
		case 452:
			mimbg.alpha = 1;
			
	}
}
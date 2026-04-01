import flixel.addons.display.FlxBackdrop;
import flixel.tweens.FlxTween;

var background = new FlxSprite().loadGraphic(Paths.image("menus/freeplay/daweegee/bg"));


var sideThingie = new FlxSprite().loadGraphic(Paths.image("menus/freeplay/my movie"));
sideThingie.alpha = 0;
sideThingie.x = 100;
sideThingie.color = FlxColor.GREEN;
//68ff69

var chromabb = new CustomShader('chromaticAberration');
var corr = new CustomShader('corruption');
//corr.sizeMaybe = 0.001;

var intens:Float = 0;

var select:FlxSound = FlxG.sound.load(Paths.sound("menu/daweegeeEnter"));
var esc:FlxSound = FlxG.sound.load(Paths.sound("menu/daweegeeJumpscare"));


var daweeg = new FlxSprite().loadGraphic(Paths.image("menus/freeplay/daweegee/daweegJumpscare"));
daweeg.screenCenter();
var transition = new FlxSprite().loadGraphic(Paths.image("menus/freeplay/daweegee/transition"));
transition.screenCenter();
transition.scale.set(0,0);

var noGoingBack = false;


function postCreate() {
	add(background);

    binary = new FlxBackdrop(Paths.image("menus/freeplay/daweegee/binary"), FlxAxes.X);
	binary.velocity.set(20, 0);
	binary.blend = 9;
	binary.antialiasing = false;
	//binary.alpha = 0.5;
	//add(binary);

	add(sideThingie);
	FlxTween.tween(sideThingie, {x: 0}, 1.3, {ease: FlxEase.expoOut});
	FlxTween.tween(sideThingie, {alpha: 1}, 1.3, {ease: FlxEase.expoOut});

	var yeah = new FlxText(690, 300, 0, "??????", 73);
	yeah.color = FlxColor.WHITE;
	yeah.setFormat(Paths.font('segoeUI.ttf'), 90);
	//yeah.alignment = FlxTextAlign.RIGHT;
	add(yeah);
	FlxG.camera.addShader(chromabb);
	
	insert(members.indexOf(sideThingie), binary); 
	
	daweeg.blend = 2;
	daweeg.visible = false;
	daweeg.antialiasing = false;
	add(daweeg);
	//FlxTween.tween(background, {x: -200, y: 400}, 3);
	add(transition);
	trace(FlxG.save.data.hatenaDone + FlxG.save.data.graspDone+ "menucursed? "+FlxG.save.data.daweegeeCursedMenu);

}
function fuckyou() {
	esc.play(true);
	FlxG.camera.shake(0.005, 0.4, null, true);
    daweeg.scale.set(1, 1);
	daweeg.angle = 0;
	daweeg.visible = true;
	binary.blend = 6;
	remove(binary);
	insert(members.indexOf(sideThingie)+2, binary); 
	
	FlxTween.tween(daweeg.scale, {x: 3, y: 3}, 0.4);
	FlxTween.tween(daweeg, {angle: 5}, 0.4);
	
	new FlxTimer().start(0.4, () -> 
	{
		binary.blend = 9;
		remove(binary);
		daweeg.visible = false;
		insert(members.indexOf(sideThingie), binary); 
	});
}
function enter() {
    noGoingBack = true;
	background.shader = corr;
	skipTransition = true;
	whiteTransition = false;
	FlxG.sound.music.stop();
	select.play(true);
	FlxG.camera.shake(0.003, 0.2, null, true);
	FlxG.camera.flash(0xFF68ff69, 0.4);
	FlxTween.tween(binary.velocity, {x: 1000, y: 0}, 2, {ease: FlxEase.expoIn});
	FlxTween.tween(transition.scale, {x: 5, y: 5}, 1, {startDelay: 1.8});
	FlxTween.tween(transition, {angle: -200}, 1, {startDelay: 1.8});
	
	enterTime = new FlxTimer().start(3, () ->  {
      PlayState.loadSong('losing grasp', 'normal');
      FlxG.switchState(new PlayState());
	});

}

var time:Float = 0;
var glichaMount:Float = 0;
function update(elapsed:Float)
{
	intens = FlxG.random.float(0, 0.006);
	chromabb.redOff = [intens, 0];
	chromabb.blueOff = [-intens, 0];

	corr.iTime = time;
	time += elapsed*2;
	corr.strength = glichaMount;
	if (noGoingBack) glichaMount += 0.01;
    




	if (controls.BACK && !esc.playing && !noGoingBack) {
		fuckyou();
	}
	if (controls.ACCEPT && !noGoingBack) {
		enter();
	}
}
//01011001 01010100 01010000 00100000 01001001 01001110 01010110 01000001 01011010 01001001 01001111 01001110

//PlayState.loadSong('losing grasp', 'normal');
//FlxG.switchState(new PlayState());
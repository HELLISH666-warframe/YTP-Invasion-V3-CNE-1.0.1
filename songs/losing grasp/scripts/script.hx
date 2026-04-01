import flixel.tweens.FlxTween;
import flixel.text.FlxText;
import lime.graphics.Image;
import hxvlc.flixel.FlxVideoSprite;

var devMode = false;
var morse:FlxText;
var chromabb = new CustomShader('chromaticAberration');
var chromWarp = new CustomShader('chromaticWarp');
var bloom:CustomShader = new CustomShader("Bloom");
var bloomaMount = 0.8;
//gigamagic = new Character(-400, -50, "gigyasmagic", false);
//bffSmal = new Character(700, -50, "bfgrasp", false);
var ohgodOHFUCK = false;

//
if (FlxG.save.data.daweegeeCursedMenu)
	importScript("data/scripts/noPausing");
//
if (FlxG.save.data.midsongvids_toggle) {
	var outro = new FlxVideoSprite(0, 0);

	outro.autoPause = false;
	outro.load(Assets.getPath(Paths.video("grasp-outro")));
	outro.visible = false;
}
//
function create() {
	for (sL in strumLines)
		sL.onNoteUpdate.add(function(event) {
			event.note.alpha = event.strum.alpha;
			if (event.note.isSustainNote)
				event.note.alpha *= 0.6;
		});
}

function postCreate() {
	GameOverSubstate.script = 'data/scripts/gameovers/grasp';

	morse = new FlxText(960, 600, 0, "--- -... . -.-- / .-- . . --. . . --..-- / -.. . ... - .-. --- -.-- / -- .- .-. .. ---", 12);
	morse.setFormat(Paths.font('micross.ttf'), 85);
	morse.cameras = [camHUD2];
	morse.scrollFactor.set();

	if (!devMode)
		camHUD.alpha = 0.001;
	if (!devMode)
		camGame.visible = false;

	if (FlxG.save.data.flashing_toggle) {
		camGame.addShader(bloom);
		camGame.addShader(chromWarp);
		camGame.addShader(chromabb);
		bloom.data.Size.value = [10, 10];
	}
	// chromWarp.distortion = 2;
	// camHUD.addShader(chromabb);
	// chromabb.alpha = false;

	if (FlxG.save.data.midsongvids_toggle) {
		outro.bitmap.onFormatSetup.add(function() {
			outro.cameras = [camHUD2];
			outro.scale.set(1.5, 1.5);
			outro.updateHitbox();
		});

		add(outro);
	}
}

// trace(FlxG.save.data.hatenaDone + FlxG.save.data.graspDone + "menucursed? " + FlxG.save.data.daweegeeCursedMenu);
function onCountdown(event:CountdownEvent) {
	event.cancel();
}

function onSubstateOpen() {
	if (!FlxG.save.data.midsongvids_toggle)
		return;
	if (outro.visible)
		outro.pause();
}

function onSubstateClose() {
	if (!FlxG.save.data.midsongvids_toggle)
		return;
	if (outro.visible)
		outro.play();
}

// upset
var intens:Float = 0;
var intensi2 = 0;
var iconAngle = 1.4;
var gulp = 2.5;
var shiverMeTimbers = 5;

function bloomHit()
	bloomaMount = 0.5;

function warpHit()
	FlxTween.num(5, 0, 2.2, {ease: FlxEase.expoOut}, (val:Float) -> {
		chromWarp.distortion = val;
	});

function flash1() {
	if (devMode)
		return;
	camHUD.visible = true;
	camGame.visible = true;
}

function flash2() {
	if (devMode)
		return;
	if (FlxG.save.data.flashing_toggle) {
		camHUD.visible = false;
		camGame.visible = false;
	}
}

var flashZoomAmount = 0.015;

function flashZoom() {
	if (devMode)
		return;
	flashZoomAmount *= 1.8;
	defaultCamZoom += flashZoomAmount;
	FlxG.camera.zoom = defaultCamZoom;
}

function update(elapsed:Float) {
	if (intensi2 > 0)
		intensi2 -= 0.2;
	intens = FlxG.random.int(0, intensi2) / 800;
	chromabb.redOff = [intens, 0];
	chromabb.blueOff = [-intens, 0];
	if (FlxG.save.data.flashing_toggle) {
		bloomaMount = FlxMath.lerp(bloomaMount, 0.8, elapsed * 2);
		bloom.data.dim.value = [bloomaMount, bloomaMount];
	}

	if ((health > 1.6) && ohgodOHFUCK) {
		iconP2.angle = iconAngle;
		iconAngle *= -1;
	}

	if ((curBeat >= 480) && (curBeat < 544)) {
		if (FlxG.save.data.flashing_toggle) {
			shiverMeTimbers *= -1;
			gulp *= -1;
			if (curBeat >= 512) {
				camHUD.x = shiverMeTimbers;
				camGame.x = gulp;
			} else {
				camHUD.x = gulp;
			}
		}
	} else {
		camHUD.x = 0;
		camGame.x = 0;
	}
}

var addtothezoom = 0;

function onEvent(__event) {
	if (__event.event.name == "Camera Movement") {
		if (ohgodOHFUCK && (curBeat >= 194)) {
			if ((curBeat < 284) || (curBeat >= 288)) {
				if (curCameraTarget == 0)
				{
					defaultCamZoom = 0.5 + addtothezoom;
				} else {
					defaultCamZoom = 0.85 + addtothezoom;
				}
			}
		}
	}
}

function onNoteHit(event) {
	if (ohgodOHFUCK && event.character == strumLines.members[0].characters[0]) {
		if (health > 0.1)
			event.healthGain += 0.02;

		if (FlxG.save.data.flashing_toggle) {
			camGame.shake(0.004, (Conductor.stepCrochet / 1000) * 1, null, true);
			camHUD.shake(0.005, (Conductor.stepCrochet / 1000) * 1, null, true);
			intensi2 = 15;
		}
	}
}

function stepHit() {
	switch (curStep) {
		case 1:
			if (!devMode) camGame.flash(FlxColor.BLACK, (Conductor.stepCrochet / 1000) * 64);
			camGame.visible = true;
		case 65:
			add(morse);
			FlxTween.tween(morse, {x: -2220}, (Conductor.stepCrochet / 1000) * 60);
			dad.cameraOffset.x = 50;
		case 128:
			morse.destroy();
			FlxTween.tween(camHUD, {alpha: 1}, 0.4, {ease: FlxEase.quadOut});

		case 704:
			camGame.followLerp = 0;
			// dad.cameraOffset.x = -210;
			FlxTween.tween(camGame.scroll, {x: -510}, 3, {ease: FlxEase.sineInOut});
			cpuStrums.forEach(function(e) {
				FlxTween.tween(e, {alpha: 0}, (Conductor.stepCrochet / 1000) * 8, {ease: FlxEase.quadOut});
			});
			FlxTween.num(0, 3, (Conductor.stepCrochet / 1000) * 64, {ease: FlxEase.expoIn}, (val:Float) -> {
				chromWarp.distortion = val;
			});

		case 768:
			camGame.followLerp = 0.04;
			dad.cameraOffset.x = -50;
			camHUD.visible = true;
			camGame.visible = true;
			ohgodOHFUCK = true;
			window.title = "YOU CANNOT GRASP THE TRUE FORM OF MY SOME STREET MAGIC";
			window.setIcon(Image.fromBytes(Assets.getBytes(Paths.image('stages/streetmagic/icon'))));

		case 896:
			camHUD.visible = true;
			camGame.visible = true;

		case 1088:
			camGame.followLerp = 0.08;
		case 1120:
			camGame.followLerp = 0.12;
		case 1136 | 1140:
			camGame.followLerp = 0;
			camGame.zoom = 0.75;
			defaultCamZoom = 0.75;
			camGame.focusOn(FlxPoint.weak(dad.cameraOffset.x - 100, dad.cameraOffset.y));
		case 1138 | 1142:
			camGame.zoom = 1.75;
			defaultCamZoom = 1.75;
			camGame.focusOn(FlxPoint.weak(750, 475));
		case 1144:
			camGame.zoom = 0.625;
			defaultCamZoom = 0.625;
			camGame.focusOn(FlxPoint.weak(230, 100));
		case 1152:
			camGame.followLerp = 0.04;
		case 1664:
			camHUD.visible = true;
			camGame.visible = true;
		case 2174:
			camHUD.addShader(chromabb);

		case 2944:
			camHUD.visible = false;
			camGame.visible = false;
		case 2950:
			addtothezoom += 0.05;
		case 2960:
			camGame.followLerp = 0;
			camGame.zoom = 0.6;
			defaultCamZoom = 0.6;
			camGame.focusOn(FlxPoint.weak(dad.cameraOffset.x - 400, dad.cameraOffset.y));
			camGame.visible = true;
			camHUD.visible = false;
		case 2966:
			camGame.zoom = 1.65;
			defaultCamZoom = 1.65;
			camGame.focusOn(FlxPoint.weak(750, 475));
		case 2972:
			camGame.zoom = 0.5;
			defaultCamZoom = 0.5;
			camGame.focusOn(FlxPoint.weak(0, 100));
		case 2976:
			camHUD.visible = true;
			camGame.followLerp = 0.04;
		case 3488:
			// camHUD.visible = true;
			camGame.visible = false;
		case 3500:
			FlxTween.tween(camHUD, {alpha: 0.001}, 0.5, {ease: FlxEase.bounceOut});

		case 3520:
			if (FlxG.save.data.midsongvids_toggle) {
				outro.play();
				outro.visible = true;
			}
		case 3648:
			if (FlxG.save.data.midsongvids_toggle) {
				outro.visible = false;
				remove(outro);
			}
	}
}

function onSongEnd() {
	FlxG.save.data.graspDone = true;
	if (FlxG.save.data.daweegeeCursedMenu) {
		skipTransition = false;
		// whiteTransition = true;
	}
	FlxG.save.data.daweegeeCursedMenu = false;
}

/**
 * All video variables should be declared in this array, otherwise the custom focus handler
 * won't happen, and weird behaviour might happen.
 */
var videosToHandle:Array<FlxVideoSprite> = [outro];

function onSubstateOpen() {
	// check: should we be playing a video?
	// if yes: pause all videos that are visible (so playing)
	// otherwise: do nothing, the variables would be null anyway
	if (FlxG.save.data.midsongvids_toggle) {
		for (vid in videosToHandle) {
			if (vid.visible) {
				vid.pause();
			}
		}
	}
}

function onSubstateClose() {
	// check: should we be playing a video?
	// if yes: resume all videos that are visible (so playing)
	// otherwise: do nothing, the variables would be null anyway
	if (FlxG.save.data.midsongvids_toggle) {
		for (vid in videosToHandle) {
			if (vid.visible) {
				vid.resume();
			}
		}
	}
}

/** NOTE for: onFocusLost() | onFocus()
 * Since hxvlc.flixel.FlxVideo/FlxVideoSprite doesn't have an "isPlaying" variable, we
 * check if the video is visible instead. If it isn't, then the video shouldn't be
 * playing in the first place.								~ xavi. (thatoneidiotxav)
**/
function onFocusLost() {
	// check: should we be playing a video?
	// if yes: run other check
	if (FlxG.save.data.midsongvids_toggle) {
		// check: in unpaused gameplay?
		// if yes: pause video
		// otherwise: do nothing, videos should already be paused
		if (!paused) {
			for (vid in videosToHandle) {
				if (vid.visible) {
					vid.pause();
				}
			}
		}
	}
}

function onFocus() {
	// check: should we be playing a video?
	// if yes, run other check
	if (FlxG.save.data.midsongvids_toggle) {
		// check: in unpaused gameplay?
		if (!paused) {
			for (vid in videosToHandle) {
				if (vid.visible) {
					vid.resume();
				}
			}
		}
	}
}

// FlxG.save.data.popupName: the name of the popup you want to trigger (also the file name of the popup image)
if (FlxG.save.data.popupName == null)
	FlxG.save.data.popupName = "test";
var appear:FlxSound = FlxG.sound.load(Paths.sound("menu/popup"));
var select:FlxSound = FlxG.sound.load(Paths.sound("menu/menuClick"));

function create() {
	if (!FlxG.mouse.visible)
		FlxG.mouse.visible = true;
	subCam = new FlxCamera(0, 0, 960, 720);
	subCam.bgColor = 0;
	FlxG.cameras.add(subCam, false);

	button = new FunkinSprite(600);
	button.frames = Paths.getSparrowAtlas("menus/popups/popupButton");
	button.animation.addByPrefix("idle", "popupButton normal", 24, false);
	button.animation.addByPrefix("click", "popupButton hovered", 24, false);
	button.animation.play("idle");

	thePopup = new FunkinSprite();
	thePopup.loadGraphic(Paths.image("menus/popups/" + FlxG.save.data.popupName));
	for (i in [thePopup, button]) {
		i.cameras = [subCam];
		// i.scale.set(1.35,1.35);
		i.scrollFactor.set(0, 0);
		i.updateHitbox();
		i.screenCenter();
	}
	button.y = thePopup.y + thePopup.height - 40;
	add(thePopup);
	add(button);
	appear.play(true);
	trace("hiiiee");
}

function update(elapsed) {
	if (FlxG.mouse.overlaps(button)) 
		FlxG.mouse.load(Assets.getBitmapData(Paths.image('game/cursorHover')));
	else FlxG.mouse.load(Assets.getBitmapData(Paths.image('game/cursor')));
	if (FlxG.mouse.overlaps(button) && (FlxG.mouse.justPressed) && button.animation.finished) {
		button.animation.play("click");
		select.play(true);
		button.animation.finishCallback = function(name:String) {
			if (name == 'click') {
				close();
				if (FlxG.save.data.popupName == "warning")
					FlxG.save.data.wk5canPlay = true;
			}
		}
	}
	// if (controls.BACK)
	//  close();
}

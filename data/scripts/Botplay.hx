if (!FlxG.save.data.botplay_toggle) disableScript();
camBot = new FlxCamera(0, 0, 960, 720);
camBot.bgColor = 0;

var botAnnot = new FlxSprite(0, 0).makeGraphic(250, 105, FlxColor.BLACK);
botAnnot.alpha = 0.7;

function postCreate() {
    player.cpu = true;
    botAnnot.cameras = [camBot];
    botAnnot.x = FlxG.random.int(0, FlxG.width-botAnnot.width);
    botAnnot.y = FlxG.random.int(0, FlxG.height-botAnnot.height);
    
    annotText = new FlxText(botAnnot.x+5, botAnnot.y+5, 0, "i'm cheating btw", 12);
	annotText.setFormat(Paths.font('vcr.ttf'), 24);
	annotText.cameras = [camBot];
   
    add(botAnnot);
    add(annotText);

    new FlxTimer().start(FlxG.random.float(0.5, 7), () ->
	{
        FlxG.cameras.add(camBot, false);
	});
}
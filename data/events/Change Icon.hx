import funkin.game.HealthIcon;

function onEvent(__event) {
	if (__event.event.name == "Change Icon") {
		//var icon:Bool = __event.event.params[0];
		var character:String = __event.event.params[1];

		newIcon = new HealthIcon(character, __event.event.params[0]);
        newIcon.cameras = [camHUD];
        newIcon.y = healthBar.y - (newIcon.height / 2);
        insert(members.indexOf(healthBarBG)+1, newIcon);

		if (__event.event.params[0] == true) {
			remove(iconP1);
			newIcon.x = healthBar.x + (healthBar.width * (FlxMath.remapToRange(healthBar.percent, 0, 100, 1, 0)) - 26);
			iconP1 = newIcon;
		} else { // assume "Opponent" is selected
		   remove(iconP2);
		   newIcon.x = healthBar.x + (healthBar.width * (FlxMath.remapToRange(healthBar.percent, 0, 100, 1, 0))) - (newIcon.width - 26);
		   iconP2 = newIcon;
		}

		var bfColor = __event.event.params[2];
    	var dadColor = __event.event.params[3];
		
		healthBar.createFilledBar((PlayState.opponentMode ? bfColor : dadColor), (PlayState.opponentMode ? dadColor : bfColor));
		healthBar.updateBar();
		health -=0.00002;
	}
}
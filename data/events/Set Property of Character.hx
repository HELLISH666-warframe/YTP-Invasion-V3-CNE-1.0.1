function onEvent(event) {
	if (event.event.name == "Set Property of Character") {
		var char = PlayState.instance.strumLines.members[event.event.params[0]];
		var index = event.event.params[1];
		var param = event.event.params[2];
		var value = event.event.params[3];

		switch (param) {
			case "alpha":
				char.characters[index].alpha = FlxMath.bound(value, 0.0, 1.0);
			default:
				trace("SET PROPERTY OF CHARACTER EVENT - Parameter given is invalid or empty!");
		}
	}
}
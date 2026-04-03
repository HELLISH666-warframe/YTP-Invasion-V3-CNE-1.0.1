function onEvent(_) {
	if (_.event.name == "Set Property of Character") {
		var char = PlayState.instance.strumLines.members[_.event.params[0]];
		var index = _.event.params[1];
		var param = _.event.params[2];
		var value = _.event.params[3];

		switch (param) {
			case "alpha":
				char.characters[index].alpha = FlxMath.bound(value, 0.0, 1.0);
			default:
				trace("SET PROPERTY OF CHARACTER EVENT - Parameter given is invalid or empty!");
		}
	}
}
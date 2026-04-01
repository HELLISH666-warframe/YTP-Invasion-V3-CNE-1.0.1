if (FlxG.save.data.flashing_toggle) {
	var vhs:CustomShader = new CustomShader("vhs");
	var vhsCams = FlxG.cameras.list; // Defaults to all cameras within FlxG.cameras. Use an array of cameras if specifications needed.

	function postCreate() {
		for (cam in vhsCams)
			cam.addShader(vhs);
	}

	var time:Float = 0.0;

	function update(elapsed) {
		vhs.iTime = time;
		time += elapsed * 3;
	}

	function destroy() {
		for (cam in vhsCams)
			cam.removeShader(vhs);
	}
}

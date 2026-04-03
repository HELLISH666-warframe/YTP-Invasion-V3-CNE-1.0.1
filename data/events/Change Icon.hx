function onEvent(_) {
	if (_.event.name == "Change Icon") {
		_.event.params[0] ? iconP1.setIcon(_.event.params[1]):
		iconP2.setIcon(_.event.params[1]);
		
		healthBar.createFilledBar((PlayState.opponentMode ? _.event.params[2] : _.event.params[3]), (PlayState.opponentMode ? _.event.params[3] : _.event.params[2]));
		healthBar.updateBar();
		health -=0.00002;
	}
}
function onNoteCreation(event) {
    if (event.noteType != "MIM Pixel") return;
    event.cancel(true);


    var note = event.note;
	if (event.note.isSustainNote) {
		note.loadGraphic(Paths.image('game/notes/mario/arrowends'), true, 7, 6);
		note.animation.add("hold", [event.strumID]);
		note.animation.add("holdend", [4 + event.strumID]);
	} else {
		note.loadGraphic(Paths.image('game/notes/mario/arrows'), true, 17, 17);
		note.animation.add("scroll", [4 + event.strumID]);
	}
	note.scale.set(6, 6);
	note.updateHitbox();
    note.antialiasing = false;
}

function onPlayerHit(event:NoteHitEvent) {
    if (event.note.noteType != "MIM Pixel") return;
    var skin:String = event.note.noteType;
    event.showSplash = false;
}
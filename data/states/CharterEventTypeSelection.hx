// This simply prevents the stupid fucking bounce effect from happening
// in the menu.
// ...Seriously, why is that a thing?!
function postCreate() {
    FlxTween.completeTweensOf(camera);
}
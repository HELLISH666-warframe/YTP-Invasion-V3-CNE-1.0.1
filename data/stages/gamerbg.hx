var epic3d = new CustomShader('3D Floor');

function create()
{
    importScript("data/scripts/sanic");
}

function postCreate() {
    sanicfloor.shader = epic3d;
    //sanicfloor.scrollFactor.set(0.5, 0.5);
}

function update(elapsed) {
    epic3d.curveX = (((FlxG.camera.scroll.x + (FlxG.width / 2)) - sanicfloor.getMidpoint().x) / 0.15) / Math.PI / sanicfloor.width;
    epic3d.curveY = (((FlxG.camera.scroll.y + (FlxG.height / 2)) - sanicfloor.getMidpoint().y) * sanicfloor.scrollFactor.y) / Math.PI / sanicfloor.height;
}
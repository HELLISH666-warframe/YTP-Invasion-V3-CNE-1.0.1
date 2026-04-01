function create() importScript("data/scripts/classicNotes");
function postCreate()
{
    FlxG.camera.bgColor = 0xFF086d0b;
    spot1.visible = false;
    spot2.visible = false;
    spot3.visible = false;

    camGame.followLerp = 99;
}

var switchLights = false;

function goesSoft()
{
    spot1.visible = false;
    spot2.visible = false;
    spot3.visible = false;
}

function goesLight()
{
    checkBeat = curBeat + 1;
    spot3.visible = false;

    if ((checkBeat % 4))
    {
        if (!switchLights)
        {   
            spot1.visible = true;
        }
        else
        {
            spot2.visible = true;
        }
        switchLights = !switchLights;
    }
    else if ((checkBeat % 2))
    {
        spot1.visible = false;
        spot2.visible = false;
    }
}

function goesHard()
{
    checkBeat = curBeat + 1;
    if (checkBeat % 4)
    {
        spot1.visible = true;
    }
    else
    {
        spot1.visible = false;
    }

    if ((checkBeat % 2) && !(checkBeat % 4))
    {   
        if (!switchLights)
        {   
            spot2.visible = true;
        }
        else
        {
            spot3.visible = true;
        }
        switchLights = !switchLights;
    }
    else
    {
        spot2.visible = false;
        spot3.visible = false;
    }
}

function goesCRAZY()
{
    checkBeat = curBeat + 1;

    if ((checkBeat % 2))
    {  
        spot1.visible = true;
    }
    else
    {   
        spot1.visible = false;
        if (!switchLights)
        {   
            spot3.visible = true;
            spot2.visible = false;
        }
        else
        {
            spot2.visible = true;
            spot3.visible = false;
        }
        switchLights = !switchLights;
    }
}

//if theres a better way of checking for curBeat ranges, pls lmk ~abyss
function beatHit(beat)
{

    if(FlxG.save.data.flashing_toggle)
    {
        if (beat == 0)
        {
            camGame.followLerp = 0.06;
        }

        if ((beat >= 16) && (beat < 32))
        {
            goesLight();
        }
        if ((beat >= 32) && (beat < 44))
        {
            goesHard();
        }
        if ((beat >= 48) && (beat < 76))
        {
            goesCRAZY();
        }
        
        if (beat == 76)
        {
            goesSoft();
        }
        if ((beat >= 80) && (beat < 96))
        {
            goesLight();
        }
        if ((beat >= 96) && (beat < 128))
        {
            if ((beat >= 108) && (beat < 112))
            {
                goesSoft();
            }
            else
            {
                goesCRAZY();
            }
        }
        if ((beat >= 128) && (beat < 160))
        {
            if ((beat >= 140) && (beat < 144))
            {
                goesSoft();
            }
            else
            {
                goesHard();
            }
        }
        if ((beat >= 160) && (beat < 190))
        {
            goesLight();
        }
        if ((beat >= 192) && (beat < 220))
        {
            goesHard();
        }
        if ((beat >= 224) && (beat < 252))
        {
            goesCRAZY();
        }
        if (beat == 252)
        {
            goesSoft();
        }
        if ((beat >= 256) && (beat < 264))
        {
            goesLight();
        }
        if ((beat >= 264) && (beat < 304))
        {
            if ((beat >= 284) && (beat < 288))
            {
                goesSoft();
            }
            else
            {
                goesCRAZY();
            }
        }
        if ((beat >= 304) && (beat < 316))
        {
            goesHard();
        }
        if ((beat >= 320) && (beat < 336))
        {
            goesLight();
        }
    }
}
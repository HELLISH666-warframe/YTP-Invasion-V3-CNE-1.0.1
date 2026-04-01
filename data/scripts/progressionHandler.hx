import funkin.savedata.FunkinSave;

//WEEK TRACKER
weegScore = FunkinSave.getWeekHighscore("weegee", "normal").score;
kingScore = FunkinSave.getWeekHighscore("faces of evil", "normal").score;
octoScore = FunkinSave.getWeekHighscore("octogonapus", "normal").score;
eggScore = FunkinSave.getWeekHighscore("robotnik", "normal").score;
sanicScore = FunkinSave.getWeekHighscore("major league", "normal").score;
if(weegScore > 0 && kingScore > 0 && octoScore > 0 && eggScore > 0 && sanicScore > 0) 
FlxG.save.data.unlockedFolder = true; else FlxG.save.data.unlockedFolder = false;

//SEARCH TRACKER
pbScore = FunkinSave.getSongHighscore("peanut butter", "normal").score;
mm2Score = FunkinSave.getSongHighscore("mm2funk", "normal").score;
tailScore = FunkinSave.getSongHighscore("tailblazer", "normal").score;
sadScore = FunkinSave.getSongHighscore("sadistic", "normal").score;
fireScore = FunkinSave.getSongHighscore("fire flowa", "normal").score;
omgScore = FunkinSave.getSongHighscore("oh my god", "normal").score;
smokeScore = FunkinSave.getSongHighscore("smoke", "normal").score;
nbScore = FunkinSave.getSongHighscore("no breathing", "normal").score;
sxrScore = FunkinSave.getSongHighscore("sexer", "normal").score;
yeeScore = FunkinSave.getSongHighscore("important", "normal").score;
if(pbScore > 0 && mm2Score > 0 && tailScore > 0 && sadScore > 0 && fireScore > 0 && omgScore > 0 && smokeScore > 0 && nbScore > 0 && sxrScore > 0 && yeeScore > 0) 
FlxG.save.data.unlockedDS = true; else FlxG.save.data.unlockedDS = false;

//ENDGAME TRACKER
hatenaScore = FunkinSave.getSongHighscore("hatena", "normal").score;
if (hatenaScore > 0) FlxG.save.data.hatenaDone = true; else FlxG.save.data.hatenaDone = false;
graspScore = FunkinSave.getSongHighscore("losing grasp", "normal").score;
if (graspScore > 0) FlxG.save.data.graspDone = true; else FlxG.save.data.graspDone = false;

trace("are the weeks done? "+FlxG.save.data.unlockedFolder+". are the Search songs done? "+FlxG.save.data.unlockedDS+".");
if (FlxG.save.data.unlockedFolder && FlxG.save.data.unlockedDS) trace("wow so is hatena done? "+FlxG.save.data.hatenaDone+". is grasp done? "+FlxG.save.data.graspDone+".");
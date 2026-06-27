package experiment;

import experiment.ui.FirstTimeState;
import flixel.FlxG;
import experiment.save.Save;
import flixel.FlxState;

class InitState extends FlxState
{
	override public function create()
	{
		super.create();

		Save.init();

		if (Save.data.firstTime)
			FlxG.switchState(() -> new FirstTimeState());
	}
}

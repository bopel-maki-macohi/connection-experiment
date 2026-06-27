package experiment.ui;

import flixel.text.FlxText;
import flixel.FlxState;

class FirstTimeState extends FlxState
{
	var introText:FlxText;

	override function create()
	{
		super.create();

        introText = new FlxText();
	}
}

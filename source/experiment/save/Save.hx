package experiment.save;

import lime.app.Application;
import flixel.FlxG;

class Save
{
	public static var data:SaveData;

	public static function init()
	{
		load();

		Application.current.onExit.add(function(l)
		{
			save();
		});
	}

	public static function load()
	{
		FlxG.save.bind('Connection-Experiment', 'Maki');

		data = FlxG.save.data.experiment;

		data ??= {
			firstTime: null,
		};

		data.firstTime ??= true;
	}

	public static function save()
	{
		var saveData:SaveData = {
			firstTime: false,
		};

		FlxG.save.data.experiment = saveData;

		FlxG.save.flush();
	}
}

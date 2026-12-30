package funkin.game.modchart.modifiers;

import funkin.states.*;

class BeatModifier extends NoteModifier
{
	override function getName() return 'beat';
	
	override function getPos(time:Float, visualDiff:Float, timeDiff:Float, beat:Float, pos:Vector3, data:Int, player:Int, obj:FlxSprite)
	{
		if (getValue(player) == 0) return pos;
		var accelTime:Float = 0.3;
		var totalTime:Float = 0.7;
		@:privateAccess
		var beatPhase = PlayState.instance.curDecBeat + accelTime;
		var evenBeat = Std.int(beatPhase) % 2 != 0;
		
		if (beatPhase < 0) return pos;
		
		beatPhase -= Math.floor(beatPhase);
		beatPhase += 1;
		beatPhase -= Math.floor(beatPhase);
		if (beatPhase >= totalTime) return pos;
		
		var amount:Float = 0;
		if (beatPhase < accelTime)
		{
			amount = MathUtil.scale(beatPhase, 0, accelTime, 0, 1);
			amount *= amount;
		}
		else
		{
			amount = MathUtil.scale(beatPhase, accelTime, totalTime, 1, 0);
			amount = 1 - (1 - amount) * (1 - amount);
		}
		if (evenBeat) amount *= -1;
		
		var shift = 40 * amount * FlxMath.fastSin((visualDiff / 30) + Math.PI / 2);
		pos.x += getValue(player) * shift;
		return pos;
	}
}
package funkin.game.modchart;

#if HSCRIPT_ALLOWED
import funkin.scripting.HScript;
#end

// could be added automaticaly instead of manually (todo ???)
class ScriptedModifier extends Modifier
{
	var name:String;
	var prefix:String;
	var modName:String;
	var modUpdate:Bool = false;
	var modOrder:Int = DEFAULT;
	var modType:ModifierType = MISC_MOD;
	
	var script:Null<HScript> = null;
	
	public function new(modMgr:ModManager, name:String = '', prefix:String = '', ?parent:Modifier)
	{
		this.prefix = prefix;
		
		modName = (this.name = name).toLowerCase();
		
		//final scriptPath:String = FunkinScript.getPath('scripts/modifiers/$name');
		
		//if (FunkinAssets.exists(scriptPath)) script = FunkinScript.fromFile(scriptPath, name, PlayState.instance?.scripts?.scriptShareables);
		
		if (script == null /*|| script.parsingFailed()*/)
		{
			Logger.log('Modifier script "$name" could not be loaded', WARN);
			
			script = FlxDestroyUtil.destroy(script);
		}
		else
		{
			script.set('NOTE_MOD', NOTE_MOD);
			script.set('MISC_MOD', MISC_MOD);
			
			script.set('FIRST', FIRST);
			script.set('PRE_REVERSE', PRE_REVERSE);
			script.set('REVERSE', REVERSE);
			script.set('POST_REVERSE', POST_REVERSE);
			script.set('DEFAULT', DEFAULT);
			script.set('LAST', LAST);
			
			@:privateAccess (cast script.interp : extensions.hscript.InterpEx).parent = this;
			
			modName = (script.call('getName', this) ?? modName);
			
			modType = (script.call('getModType', this) ?? MISC_MOD);
			
			modOrder = (script.call('getOrder', this) ?? DEFAULT);
			
			modUpdate = (script.call('doesUpdate', this) ?? (modType == MISC_MOD));
		}
		
		super(modMgr, parent);
		
		script?.call('onLoad', [modMgr, name, prefix, parent], this);
	}
	
	public override function getOrder():Int return modOrder;
	
	public override function getName():String return modName;
	
	public override function doesUpdate():Bool return modUpdate;
	
	public override function getModType():ModifierType return modType;
	
	public override function getSubmods():Array<String> return cast(script?.call('getSubmods', this) ?? []);
	
	public override function getPos(time:Float, visualDiff:Float, timeDiff:Float, beat:Float, pos:Vector3, data:Int, player:Int, obj:FlxSprite)
	{
		return (script?.call('getPos', [time, visualDiff, timeDiff, beat, pos, data, player, obj], this) ?? pos);
	}
	
	public override function update(elapsed:Float):Void script?.call('onUpdate', [elapsed], this);
	
	public override function updateNote(beat, obj, pos, player) script?.call('updateNote', [beat, obj, pos, player], this);
	
	public override function updateReceptor(beat, obj, pos, player) script?.call('updateReceptor', [beat, obj, pos, player], this);
	
	public override function updateNoteSplash(beat, obj, pos, player) script?.call('updateNoteSplash', [beat, obj, pos, player], this);
	
	public override function updateSustainSplash(beat, obj, pos, player) script?.call('updateSustainSplash', [beat, obj, pos, player], this);
	
	public override function destroy():Void
	{
		script?.call('destroy', this);
		script?.destroy();
		script = null;
		
		super.destroy();
	}
}

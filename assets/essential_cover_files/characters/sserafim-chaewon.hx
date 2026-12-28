import animate.internal.elements.FlxSpriteElement;

var lipSyncSprite:FunkinSprite;

final LIP_SYNC_OFFSETS = ['idle' => {
  offset: [41, 3],
  angle: -166
}, 'singUP' => {
  offset: [38, 0],
  angle: -168
}, 'singRIGHT' => {
  offset: [39, 1],
  angle: -165
}, 'singDOWN' => {
  offset: [41, 3],
  angle: -167
}, 'singLEFT' => {
  offset: [40, 2],
  angle: -165
}];

function onCreatePost()
{
  createLipSync(0, 0);
  lipSyncSprite.flipX = !this.isPlayer;

  var element:FlxSpriteElement = new FlxSpriteElement(lipSyncSprite);
  element.active = false; // We disable the element here so we can control when it updates.

  for (frame in this.getFramesWithKeyword("mouth default"))
  {
    frame.add(element);
  }
}

function onUpdatePost(elapsed:Float)
{
  // lipSyncSprite.anim.curAnim.curFrame = Math.floor((Conductor.songPosition / 1000) * 24) - 1;

  if (LIP_SYNC_OFFSETS.exists(this.getAnimationName()) && lipSyncSprite != null)
  {
    var data = LIP_SYNC_OFFSETS.get(this.getAnimationName());

    lipSyncSprite.offset.set(data.offset[0], data.offset[1]);
    lipSyncSprite.angle = data.angle;
  }
}

function createLipSync(x, y)
{
  lipSyncSprite = new FunkinSprite();
  lipSyncSprite.loadAtlas("sserafim-lipsync", "sserafim");
  lipSyncSprite.anim.addByFrameLabel("lipsync", "LSFM lip sync final(1)", 24, false);
  lipSyncSprite.anim.play("lipsync");
}
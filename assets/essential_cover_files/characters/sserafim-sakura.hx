import animate.internal.elements.FlxSpriteElement;

var lipSyncSprite:FunkinSprite;

final LIP_SYNC_OFFSETS = ['idle' => {
    offset: [7, 2],
    angle: -14
  }, 'singUP' => {
    offset: [8, 1],
    angle: -15
  }, 'singRIGHT' => {
    offset: [7, 2],
    angle: -15
  }, 'singDOWN' => {
    offset: [6, 3],
    angle: -15
  }, 'singLEFT' => {
    offset: [7, 2],
    angle: -14
  }, 'singUP-joint' => {
    offset: [10, -1],
    angle: -14
  }, 'singRIGHT-joint' => {
    offset: [6, 3],
    angle: -15
  }, 'singDOWN-joint' => {
    offset: [5, 5],
    angle: -15
  }, 'singLEFT-joint' => {
    offset: [7, 2],
    angle: -16
}];

function onCreatePost()
{
    createLipSync(0, 0);
    lipSyncSprite.flipX = this.isPlayer;

    var element:FlxSpriteElement = new FlxSpriteElement(lipSyncSprite);
    element.active = false; // We disable the element here so we can control when it updates.

    for (frame in this.getFramesWithKeyword("mouth edit"))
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
#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.game.multiplayer.layer

{.warning[UnusedImport]: off.}
import allbinary_java

type
    MultiplayerBehavior* = ref object of JObject

proc newMultiplayerBehavior*(username: string): MultiplayerBehavior
proc initMultiplayerBehavior*(this: MultiplayerBehavior, username: string)
method startTick*(this: MultiplayerBehavior) {.base.}
method endTick*(this: MultiplayerBehavior) {.base.}
method getApproximateElapsed*(this: MultiplayerBehavior): int64 {.base, discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule

var MultiplayerBehavior_NULL_MULTIPLAYER_BEHAVIORValue: MultiplayerBehavior
var MultiplayerBehavior_NULL_MULTIPLAYER_BEHAVIORSet = false
var MultiplayerBehavior_NULL_MULTIPLAYER_BEHAVIORFailed = false
proc NULL_MULTIPLAYER_BEHAVIOR*(t: typedesc[MultiplayerBehavior]): MultiplayerBehavior =
    if not MultiplayerBehavior_NULL_MULTIPLAYER_BEHAVIORSet:
        MultiplayerBehavior_NULL_MULTIPLAYER_BEHAVIORSet = true
        try:
            MultiplayerBehavior_NULL_MULTIPLAYER_BEHAVIORValue = newMultiplayerBehavior(StringUtil.getInstance().EMPTY_STRING)
        except JException:
            MultiplayerBehavior_NULL_MULTIPLAYER_BEHAVIORFailed = true
            raise
    elif MultiplayerBehavior_NULL_MULTIPLAYER_BEHAVIORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MultiplayerBehavior")
    MultiplayerBehavior_NULL_MULTIPLAYER_BEHAVIORValue


proc initMultiplayerBehavior*(this: MultiplayerBehavior, username: string) =
        discard
        discard

proc newMultiplayerBehavior*(username: string): MultiplayerBehavior =
    result = jnewNamed(MultiplayerBehavior(), "org.allbinary.game.multiplayer.layer.MultiplayerBehavior")
    initMultiplayerBehavior(result, username)

method startTick*(this: MultiplayerBehavior) {.base.} =
        discard

method endTick*(this: MultiplayerBehavior) {.base.} =
        discard

method getApproximateElapsed*(this: MultiplayerBehavior): int64 {.base, discardable.} =
        return 0'i64

when defined(jStaticCheck):
    proc jStaticCheckMultiplayerBehavior() {.used.} =
        discard MultiplayerBehavior.NULL_MULTIPLAYER_BEHAVIOR


when defined(jClinits):
    proc jclinitMultiplayerBehavior*() =
        discard MultiplayerBehavior.NULL_MULTIPLAYER_BEHAVIOR



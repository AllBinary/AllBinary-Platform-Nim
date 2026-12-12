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
# package org.allbinary.media.audio

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/media/Control as ControlModule
export ControlModule
import org/allbinary/media/audio/BasicPlayer as BasicPlayerModule
export BasicPlayerModule

type
    NoPlayer* = ref object of BasicPlayer

proc newNoPlayer*(): NoPlayer
proc initNoPlayer*(this: NoPlayer)
method close*(this: NoPlayer)
method getContentType*(this: NoPlayer): string {.discardable.}
method getControl*(this: NoPlayer, controlType: string): Control {.discardable.}
method getControls*(this: NoPlayer): JArray[Control] {.discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/media/audio/NullControl as NullControlModule
export NullControlModule

var NoPlayer_NO_PLAYERStaticValue: NoPlayer
var NoPlayer_NO_PLAYERStaticSet = false
var NoPlayer_NO_PLAYERStaticFailed = false
proc NO_PLAYERStatic*(t: typedesc[NoPlayer]): NoPlayer =
    if not NoPlayer_NO_PLAYERStaticSet:
        NoPlayer_NO_PLAYERStaticSet = true
        try:
            NoPlayer_NO_PLAYERStaticValue = newNoPlayer()
        except JException:
            NoPlayer_NO_PLAYERStaticFailed = true
            raise
    elif NoPlayer_NO_PLAYERStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NoPlayer")
    NoPlayer_NO_PLAYERStaticValue


proc initNoPlayer*(this: NoPlayer) =
        initBasicPlayer(this)
        discard
        discard

proc newNoPlayer*(): NoPlayer =
    result = jnewNamed(NoPlayer(), "org.allbinary.media.audio.NoPlayer")
    initNoPlayer(result)

method close*(this: NoPlayer) =
        discard

method getContentType*(this: NoPlayer): string {.discardable.} =
        return StringUtil.getInstance().NULL_STRING

method getControl*(this: NoPlayer, controlType: string): Control {.discardable.} =
        return newNullControl()

method getControls*(this: NoPlayer): JArray[Control] {.discardable.} =
        return newJArray[Control](0, default(Control))

when defined(jStaticCheck):
    proc jStaticCheckNoPlayer() {.used.} =
        discard NoPlayer.NO_PLAYERStatic


when defined(jClinits):
    proc jclinitNoPlayer*() =
        discard NoPlayer.NO_PLAYERStatic


when declared(newNoPlayerHook0):
    newNoPlayerHook0 = proc (): BasicPlayer = newNoPlayer()


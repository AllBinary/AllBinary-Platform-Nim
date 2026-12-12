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
import org/allbinary/thread/ARunnable as ARunnableModule
export ARunnableModule
import org/allbinary/media/audio/PCClipWavPlayer as PCClipWavPlayerModule
export PCClipWavPlayerModule

type
    PCClipWavPlayer_Anon_start_1* = ref object of ARunnable
        jouter*: PCClipWavPlayer

proc newPCClipWavPlayer_Anon_start_1*(jouter: PCClipWavPlayer): PCClipWavPlayer_Anon_start_1
proc initPCClipWavPlayer_Anon_start_1*(this: PCClipWavPlayer_Anon_start_1, jouter: PCClipWavPlayer)
method run*(this: PCClipWavPlayer_Anon_start_1)

import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/media/audio/PCClipWavPlayer as PCClipWavPlayerOuterModule


# Java field initializers run after the base initializer
proc initFieldsPCClipWavPlayer_Anon_start_1(this: PCClipWavPlayer_Anon_start_1) =
    
    discard

proc initPCClipWavPlayer_Anon_start_1*(this: PCClipWavPlayer_Anon_start_1, jouter: PCClipWavPlayer) =
        initARunnable(this)
        this.initFieldsPCClipWavPlayer_Anon_start_1()
        this.jouter = jouter

proc newPCClipWavPlayer_Anon_start_1*(jouter: PCClipWavPlayer): PCClipWavPlayer_Anon_start_1 =
    result = jnewNamed(PCClipWavPlayer_Anon_start_1(), "org.allbinary.media.audio.PCClipWavPlayer_Anon_start_1")
    initPCClipWavPlayer_Anon_start_1(result, jouter)

method run*(this: PCClipWavPlayer_Anon_start_1) =
        try:
            this.jouter.start2()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            PreLogUtil.putOE(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.PROCESS, e)

when declared(newPCClipWavPlayer_Anon_start_1Hook1):
    newPCClipWavPlayer_Anon_start_1Hook1 = proc (jouter: PCClipWavPlayer): ARunnable = newPCClipWavPlayer_Anon_start_1(jouter)


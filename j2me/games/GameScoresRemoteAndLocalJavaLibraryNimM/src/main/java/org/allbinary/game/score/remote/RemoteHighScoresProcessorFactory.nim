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
# package org.allbinary.game.score.remote

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/score/remote/RemoteHighScoresProcessorInterface as RemoteHighScoresProcessorInterfaceModule
export RemoteHighScoresProcessorInterfaceModule

type
    RemoteHighScoresProcessorFactory* = ref object of JObject

proc newRemoteHighScoresProcessorFactory*(): RemoteHighScoresProcessorFactory
proc getInstance*(t: typedesc[RemoteHighScoresProcessorFactory]): RemoteHighScoresProcessorInterface {.discardable.}

import org/allbinary/game/score/remote/RemoteHighScoresProcessor as RemoteHighScoresProcessorModule
export RemoteHighScoresProcessorModule

var RemoteHighScoresProcessorFactory_SINGLETONValue: RemoteHighScoresProcessorInterface
var RemoteHighScoresProcessorFactory_SINGLETONSet = false
var RemoteHighScoresProcessorFactory_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[RemoteHighScoresProcessorFactory]): RemoteHighScoresProcessorInterface =
    if not RemoteHighScoresProcessorFactory_SINGLETONSet:
        RemoteHighScoresProcessorFactory_SINGLETONSet = true
        try:
            RemoteHighScoresProcessorFactory_SINGLETONValue = newRemoteHighScoresProcessor()
        except JException:
            RemoteHighScoresProcessorFactory_SINGLETONFailed = true
            raise
    elif RemoteHighScoresProcessorFactory_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RemoteHighScoresProcessorFactory")
    RemoteHighScoresProcessorFactory_SINGLETONValue


proc initRemoteHighScoresProcessorFactory*(this: RemoteHighScoresProcessorFactory) =
    discard

proc newRemoteHighScoresProcessorFactory*(): RemoteHighScoresProcessorFactory =
    result = jnewNamed(RemoteHighScoresProcessorFactory(), "org.allbinary.game.score.remote.RemoteHighScoresProcessorFactory")
    initRemoteHighScoresProcessorFactory(result)

proc getInstance*(t: typedesc[RemoteHighScoresProcessorFactory]): RemoteHighScoresProcessorInterface {.discardable.} =
        return RemoteHighScoresProcessorFactory.SINGLETON

when defined(jStaticCheck):
    proc jStaticCheckRemoteHighScoresProcessorFactory() {.used.} =
        discard RemoteHighScoresProcessorFactory.getInstance()
        discard RemoteHighScoresProcessorFactory.SINGLETON


when defined(jClinits):
    proc jclinitRemoteHighScoresProcessorFactory*() =
        discard RemoteHighScoresProcessorFactory.SINGLETON



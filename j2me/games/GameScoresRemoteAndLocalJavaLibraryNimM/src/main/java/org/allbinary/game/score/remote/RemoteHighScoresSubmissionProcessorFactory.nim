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
import org/allbinary/game/score/remote/RemoteHighScoresSubmissionProcessorInterface as RemoteHighScoresSubmissionProcessorInterfaceModule
export RemoteHighScoresSubmissionProcessorInterfaceModule

type
    RemoteHighScoresSubmissionProcessorFactory* = ref object of JObject

proc newRemoteHighScoresSubmissionProcessorFactory*(): RemoteHighScoresSubmissionProcessorFactory
proc getInstance*(t: typedesc[RemoteHighScoresSubmissionProcessorFactory]): RemoteHighScoresSubmissionProcessorInterface {.discardable.}

import org/allbinary/game/score/remote/RemoteHighScoresSubmissionProcessor as RemoteHighScoresSubmissionProcessorModule
export RemoteHighScoresSubmissionProcessorModule

var RemoteHighScoresSubmissionProcessorFactory_SINGLETONValue: RemoteHighScoresSubmissionProcessorInterface
var RemoteHighScoresSubmissionProcessorFactory_SINGLETONSet = false
var RemoteHighScoresSubmissionProcessorFactory_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[RemoteHighScoresSubmissionProcessorFactory]): RemoteHighScoresSubmissionProcessorInterface =
    if not RemoteHighScoresSubmissionProcessorFactory_SINGLETONSet:
        RemoteHighScoresSubmissionProcessorFactory_SINGLETONSet = true
        try:
            RemoteHighScoresSubmissionProcessorFactory_SINGLETONValue = newRemoteHighScoresSubmissionProcessor()
        except JException:
            RemoteHighScoresSubmissionProcessorFactory_SINGLETONFailed = true
            raise
    elif RemoteHighScoresSubmissionProcessorFactory_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RemoteHighScoresSubmissionProcessorFactory")
    RemoteHighScoresSubmissionProcessorFactory_SINGLETONValue


proc initRemoteHighScoresSubmissionProcessorFactory*(this: RemoteHighScoresSubmissionProcessorFactory) =
    discard

proc newRemoteHighScoresSubmissionProcessorFactory*(): RemoteHighScoresSubmissionProcessorFactory =
    result = jnewNamed(RemoteHighScoresSubmissionProcessorFactory(), "org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessorFactory")
    initRemoteHighScoresSubmissionProcessorFactory(result)

proc getInstance*(t: typedesc[RemoteHighScoresSubmissionProcessorFactory]): RemoteHighScoresSubmissionProcessorInterface {.discardable.} =
        return RemoteHighScoresSubmissionProcessorFactory.SINGLETON

when defined(jStaticCheck):
    proc jStaticCheckRemoteHighScoresSubmissionProcessorFactory() {.used.} =
        discard RemoteHighScoresSubmissionProcessorFactory.getInstance()
        discard RemoteHighScoresSubmissionProcessorFactory.SINGLETON


when defined(jClinits):
    proc jclinitRemoteHighScoresSubmissionProcessorFactory*() =
        discard RemoteHighScoresSubmissionProcessorFactory.SINGLETON



#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.input.form

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/input/form/RTSFormInput as RTSFormInputModule
export RTSFormInputModule

type
    NullRTSFormInputFactory* = ref object of JObject

proc newNullRTSFormInputFactory*(): NullRTSFormInputFactory
proc getInstance*(t: typedesc[NullRTSFormInputFactory]): RTSFormInput {.discardable.}

import org/allbinary/game/identification/BasicGroupFactory as BasicGroupFactoryModule
export BasicGroupFactoryModule

var NullRTSFormInputFactory_SINGLETONValue: RTSFormInput
var NullRTSFormInputFactory_SINGLETONSet = false
var NullRTSFormInputFactory_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[NullRTSFormInputFactory]): RTSFormInput =
    if not NullRTSFormInputFactory_SINGLETONSet:
        NullRTSFormInputFactory_SINGLETONSet = true
        try:
            NullRTSFormInputFactory_SINGLETONValue = newRTSFormInput(BasicGroupFactory.getInstance().NONE_ARRAY)
        except JException:
            NullRTSFormInputFactory_SINGLETONFailed = true
            raise
    elif NullRTSFormInputFactory_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullRTSFormInputFactory")
    NullRTSFormInputFactory_SINGLETONValue


proc initNullRTSFormInputFactory*(this: NullRTSFormInputFactory) =
    discard

proc newNullRTSFormInputFactory*(): NullRTSFormInputFactory =
    result = jnewNamed(NullRTSFormInputFactory(), "org.allbinary.game.input.form.NullRTSFormInputFactory")
    initNullRTSFormInputFactory(result)

proc getInstance*(t: typedesc[NullRTSFormInputFactory]): RTSFormInput {.discardable.} =
        return NullRTSFormInputFactory.SINGLETON

when defined(jStaticCheck):
    proc jStaticCheckNullRTSFormInputFactory() {.used.} =
        discard NullRTSFormInputFactory.getInstance()
        discard NullRTSFormInputFactory.SINGLETON


when defined(jClinits):
    proc jclinitNullRTSFormInputFactory*() =
        discard NullRTSFormInputFactory.SINGLETON



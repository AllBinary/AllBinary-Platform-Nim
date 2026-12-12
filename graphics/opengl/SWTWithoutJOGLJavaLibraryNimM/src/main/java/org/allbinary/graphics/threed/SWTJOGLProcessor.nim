#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.graphics.threed

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Runnable as RunnableModule
export RunnableModule
import javax/microedition/lcdui/Font as FontModule
export FontModule
import javax/microedition/midlet/MIDlet as MIDletModule
export MIDletModule
import org/allbinary/graphics/threed/SWTJOGLProcessor_Anon_glHolder_1 as SWTJOGLProcessor_Anon_glHolder_1Module
export SWTJOGLProcessor_Anon_glHolder_1Module
import org/allbinary/graphics/threed/GLHolder as GLHolderModule
export GLHolderModule
import org/allbinary/graphics/threed/RatioProcessor as RatioProcessorModule
export RatioProcessorModule

#SWTWithoutJOGL
type
    SWTJOGLProcessor* = ref object of Runnable
        glHolder*: GLHolder

proc newSWTJOGLProcessor*(): SWTJOGLProcessor
proc getInstance*(t: typedesc[SWTJOGLProcessor]): SWTJOGLProcessor {.discardable.}
method init*(this: SWTJOGLProcessor, display: JObject, comp: JObject)
method isHolderCreated*(this: SWTJOGLProcessor): bool {.discardable.}
method setRenderer*(this: SWTJOGLProcessor, renderer: JObject)
method isJOGL*(this: SWTJOGLProcessor): bool {.discardable.}
method createSurface*(this: SWTJOGLProcessor)
method onSurfaceCreated*(this: SWTJOGLProcessor)
method onSurfaceChangedForEvent*(this: SWTJOGLProcessor, event: JObject)
method onSurfaceChanged*(this: SWTJOGLProcessor)
method onSurfaceChangedWH*(this: SWTJOGLProcessor, width: int32, height: int32)
method addListener*(this: SWTJOGLProcessor)
method addListeners*(this: SWTJOGLProcessor, midlet: MIDlet)
method run*(this: SWTJOGLProcessor)
method clear*(this: SWTJOGLProcessor)
method setCustom*(this: SWTJOGLProcessor, width: int32, height: int32, ratio: float32)
method setRatioProcessor*(this: SWTJOGLProcessor, ratioProcessor: RatioProcessor)
method charWidth*(this: SWTJOGLProcessor, font: Font, ch: uint16): int32 {.discardable.}
method charsWidth*(this: SWTJOGLProcessor, font: Font, ch: JArray[uint16], offset: int32, length: int32): int32 {.discardable.}
method stringWidth*(this: SWTJOGLProcessor, font: Font, str: string): int32 {.discardable.}
method substringWidth*(this: SWTJOGLProcessor, font: Font, str: string, offset: int32, len: int32): int32 {.discardable.}


var SWTJOGLProcessor_instanceValue: SWTJOGLProcessor
var SWTJOGLProcessor_instanceSet = false
var SWTJOGLProcessor_instanceFailed = false
proc instance*(t: typedesc[SWTJOGLProcessor]): SWTJOGLProcessor =
    if not SWTJOGLProcessor_instanceSet:
        SWTJOGLProcessor_instanceSet = true
        try:
            SWTJOGLProcessor_instanceValue = newSWTJOGLProcessor()
        except JException:
            SWTJOGLProcessor_instanceFailed = true
            raise
    elif SWTJOGLProcessor_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SWTJOGLProcessor")
    SWTJOGLProcessor_instanceValue


# Java field initializers run after the base initializer
proc initFieldsSWTJOGLProcessor(this: SWTJOGLProcessor) =
    this.glHolder = newSWTJOGLProcessor_Anon_glHolder_1()
    discard

proc initSWTJOGLProcessor*(this: SWTJOGLProcessor) =
    this.initFieldsSWTJOGLProcessor()

proc newSWTJOGLProcessor*(): SWTJOGLProcessor =
    result = jnewNamed(SWTJOGLProcessor(), "org.allbinary.graphics.threed.SWTJOGLProcessor")
    initSWTJOGLProcessor(result)

proc getInstance*(t: typedesc[SWTJOGLProcessor]): SWTJOGLProcessor {.discardable.} =
        return SWTJOGLProcessor.instance

method init*(this: SWTJOGLProcessor, display: JObject, comp: JObject) =
        discard

method isHolderCreated*(this: SWTJOGLProcessor): bool {.discardable.} =
        return this.glHolder.isCreated

method setRenderer*(this: SWTJOGLProcessor, renderer: JObject) =
        discard

method isJOGL*(this: SWTJOGLProcessor): bool {.discardable.} =
        return false

method createSurface*(this: SWTJOGLProcessor) =
        discard

method onSurfaceCreated*(this: SWTJOGLProcessor) =
        discard

method onSurfaceChangedForEvent*(this: SWTJOGLProcessor, event: JObject) =
        discard

method onSurfaceChanged*(this: SWTJOGLProcessor) =
        discard

method onSurfaceChangedWH*(this: SWTJOGLProcessor, width: int32, height: int32) =
        discard

method addListener*(this: SWTJOGLProcessor) =
        discard

method addListeners*(this: SWTJOGLProcessor, midlet: MIDlet) =
        discard

method run*(this: SWTJOGLProcessor) =
        discard

method clear*(this: SWTJOGLProcessor) =
        discard

method setCustom*(this: SWTJOGLProcessor, width: int32, height: int32, ratio: float32) =
        discard

method setRatioProcessor*(this: SWTJOGLProcessor, ratioProcessor: RatioProcessor) =
        discard

method charWidth*(this: SWTJOGLProcessor, font: Font, ch: uint16): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method charsWidth*(this: SWTJOGLProcessor, font: Font, ch: JArray[uint16], offset: int32, length: int32): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method stringWidth*(this: SWTJOGLProcessor, font: Font, str: string): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method substringWidth*(this: SWTJOGLProcessor, font: Font, str: string, offset: int32, len: int32): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckSWTJOGLProcessor() {.used.} =
        discard SWTJOGLProcessor.getInstance()
        discard SWTJOGLProcessor.instance


when defined(jClinits):
    proc jclinitSWTJOGLProcessor*() =
        discard SWTJOGLProcessor.instance



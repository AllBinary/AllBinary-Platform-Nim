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
# package org.allbinary.image.opengles

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import org/allbinary/image/opengles/OpenGLESImageProcessor as OpenGLESImageProcessorModule
export OpenGLESImageProcessorModule

type
    ModifierOpenGLESImageProcessor* = ref object of OpenGLESImageProcessor

proc newModifierOpenGLESImageProcessor*(): ModifierOpenGLESImageProcessor
proc getInstance*(t: typedesc[ModifierOpenGLESImageProcessor]): ModifierOpenGLESImageProcessor {.discardable.}
method colorMask*(this: ModifierOpenGLESImageProcessor, gl: GL10, red: float32, green: float32, blue: float32, alpha: float32)


var ModifierOpenGLESImageProcessor_instanceCValue: ModifierOpenGLESImageProcessor
var ModifierOpenGLESImageProcessor_instanceCSet = false
var ModifierOpenGLESImageProcessor_instanceCFailed = false
proc instanceC*(t: typedesc[ModifierOpenGLESImageProcessor]): ModifierOpenGLESImageProcessor =
    if not ModifierOpenGLESImageProcessor_instanceCSet:
        ModifierOpenGLESImageProcessor_instanceCSet = true
        try:
            ModifierOpenGLESImageProcessor_instanceCValue = newModifierOpenGLESImageProcessor()
        except JException:
            ModifierOpenGLESImageProcessor_instanceCFailed = true
            raise
    elif ModifierOpenGLESImageProcessor_instanceCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ModifierOpenGLESImageProcessor")
    ModifierOpenGLESImageProcessor_instanceCValue


proc initModifierOpenGLESImageProcessor*(this: ModifierOpenGLESImageProcessor) =
    initOpenGLESImageProcessor(this)

proc newModifierOpenGLESImageProcessor*(): ModifierOpenGLESImageProcessor =
    result = jnewNamed(ModifierOpenGLESImageProcessor(), "org.allbinary.image.opengles.ModifierOpenGLESImageProcessor")
    initModifierOpenGLESImageProcessor(result)

proc getInstance*(t: typedesc[ModifierOpenGLESImageProcessor]): ModifierOpenGLESImageProcessor {.discardable.} =
        return ModifierOpenGLESImageProcessor.instanceC

method colorMask*(this: ModifierOpenGLESImageProcessor, gl: GL10, red: float32, green: float32, blue: float32, alpha: float32) =
        gl.glColor4f(red, green, blue, alpha)

when defined(jStaticCheck):
    proc jStaticCheckModifierOpenGLESImageProcessor() {.used.} =
        discard ModifierOpenGLESImageProcessor.getInstance()
        discard ModifierOpenGLESImageProcessor.instanceC


when defined(jClinits):
    proc jclinitModifierOpenGLESImageProcessor*() =
        discard ModifierOpenGLESImageProcessor.instanceC


when declared(newModifierOpenGLESImageProcessorHook0):
    newModifierOpenGLESImageProcessorHook0 = proc (): OpenGLESImageProcessor = newModifierOpenGLESImageProcessor()


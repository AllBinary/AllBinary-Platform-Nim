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

type
    OpenGLESImageDraw* = ref object of JObject

proc newOpenGLESImageDraw*(): OpenGLESImageDraw
proc getInstance*(t: typedesc[OpenGLESImageDraw]): OpenGLESImageDraw {.discardable.}
method drawRegion*(this: OpenGLESImageDraw, gl: GL10, viewHeight: int32, x_src: float32, y_src: float32, width: float32, height: float32, x: int32, y: int32, z: int32) {.base.}
method draw*(this: OpenGLESImageDraw, gl: GL10, x: int32, y: int32, z: int32) {.base.}


var OpenGLESImageDraw_instanceValue: OpenGLESImageDraw
var OpenGLESImageDraw_instanceSet = false
proc instance*(t: typedesc[OpenGLESImageDraw]): OpenGLESImageDraw =
    if not OpenGLESImageDraw_instanceSet:
        OpenGLESImageDraw_instanceSet = true
        OpenGLESImageDraw_instanceValue = newOpenGLESImageDraw()
    OpenGLESImageDraw_instanceValue


proc initOpenGLESImageDraw*(this: OpenGLESImageDraw) =
    discard

proc newOpenGLESImageDraw*(): OpenGLESImageDraw =
    result = OpenGLESImageDraw()
    initOpenGLESImageDraw(result)

proc getInstance*(t: typedesc[OpenGLESImageDraw]): OpenGLESImageDraw {.discardable.} =
        return OpenGLESImageDraw.instance

method drawRegion*(this: OpenGLESImageDraw, gl: GL10, viewHeight: int32, x_src: float32, y_src: float32, width: float32, height: float32, x: int32, y: int32, z: int32) {.base.} =
        discard

method draw*(this: OpenGLESImageDraw, gl: GL10, x: int32, y: int32, z: int32) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckOpenGLESImageDraw() {.used.} =
        discard OpenGLESImageDraw.getInstance()
        discard OpenGLESImageDraw.instance



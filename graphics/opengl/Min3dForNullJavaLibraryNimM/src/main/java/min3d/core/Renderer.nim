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
# package min3d.core

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/khronos/egl/EGLConfig as EGLConfigModule
export EGLConfigModule
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module

type
    Renderer* = ref object of JObject

proc newRenderer*(): Renderer = Renderer()



method onSurfaceCreated*(this: Renderer, gl: GL10, config: EGLConfig) {.base.} =
        raise newJException("AbstractMethodError", "onSurfaceCreated")

method onSurfaceChanged*(this: Renderer, gl: GL10, width: int32, height: int32) {.base.} =
        raise newJException("AbstractMethodError", "onSurfaceChanged")

method onDrawFrame*(this: Renderer, gl: GL10) {.base.} =
        raise newJException("AbstractMethodError", "onDrawFrame")


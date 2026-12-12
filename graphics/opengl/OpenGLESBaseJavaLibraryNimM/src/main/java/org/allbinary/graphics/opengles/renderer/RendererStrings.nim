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
# package org.allbinary.graphics.opengles.renderer

{.warning[UnusedImport]: off.}
import allbinary_java

type
    RendererStrings* = ref object of JObject
        ON_SURFACE_CREATED*: string
        ON_SURFACE_CHANGED*: string
        ON_DRAW_FRAME*: string
        ON_DRAW_FRAME_THREED*: string
        ON_DRAW_FRAME_2D*: string

proc newRendererStrings*(): RendererStrings
proc getInstance*(t: typedesc[RendererStrings]): RendererStrings {.discardable.}


var RendererStrings_instanceValue: RendererStrings
var RendererStrings_instanceSet = false
var RendererStrings_instanceFailed = false
proc instance*(t: typedesc[RendererStrings]): RendererStrings =
    if not RendererStrings_instanceSet:
        RendererStrings_instanceSet = true
        try:
            RendererStrings_instanceValue = newRendererStrings()
        except JException:
            RendererStrings_instanceFailed = true
            raise
    elif RendererStrings_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RendererStrings")
    RendererStrings_instanceValue


# Java field initializers run after the base initializer
proc initFieldsRendererStrings(this: RendererStrings) =
    this.ON_SURFACE_CREATED = "onSurfaceCreated"
    this.ON_SURFACE_CHANGED = "onSurfaceChanged"
    this.ON_DRAW_FRAME = "onDrawFrame"
    this.ON_DRAW_FRAME_THREED = "onDrawFrameThreed"
    this.ON_DRAW_FRAME_2D = "onDrawFrame2d"
    discard

proc initRendererStrings*(this: RendererStrings) =
    this.initFieldsRendererStrings()

proc newRendererStrings*(): RendererStrings =
    result = jnewNamed(RendererStrings(), "org.allbinary.graphics.opengles.renderer.RendererStrings")
    initRendererStrings(result)

proc getInstance*(t: typedesc[RendererStrings]): RendererStrings {.discardable.} =
        return RendererStrings.instance

when defined(jStaticCheck):
    proc jStaticCheckRendererStrings() {.used.} =
        discard RendererStrings.getInstance()
        discard RendererStrings.instance


when defined(jClinits):
    proc jclinitRendererStrings*() =
        discard RendererStrings.instance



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
# package org.allbinary.input.motion.button

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/motion/button/TouchButtonResource as TouchButtonResourceModule
export TouchButtonResourceModule

type
    TouchButtonDownResource* = ref object of TouchButtonResource

proc newTouchButtonDownResource*(): TouchButtonDownResource
proc initTouchButtonDownResource*(this: TouchButtonDownResource)
proc getInstance*(t: typedesc[TouchButtonDownResource]): TouchButtonResource {.discardable.}


var TouchButtonDownResource_instanceValue: TouchButtonResource
var TouchButtonDownResource_instanceSet = false
var TouchButtonDownResource_instanceFailed = false
proc instance*(t: typedesc[TouchButtonDownResource]): TouchButtonResource =
    if not TouchButtonDownResource_instanceSet:
        TouchButtonDownResource_instanceSet = true
        try:
            TouchButtonDownResource_instanceValue = newTouchButtonDownResource()
        except JException:
            TouchButtonDownResource_instanceFailed = true
            raise
    elif TouchButtonDownResource_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TouchButtonDownResource")
    TouchButtonDownResource_instanceValue


proc getInstance*(t: typedesc[TouchButtonDownResource]): TouchButtonResource {.discardable.} =
        return TouchButtonDownResource.instance

proc initTouchButtonDownResource*(this: TouchButtonDownResource) =
        initTouchButtonResource(this, "/touch_button_down_arrow_64_by_64.png", "/touch_button_down_arrow_hint_64_by_64.png")

proc newTouchButtonDownResource*(): TouchButtonDownResource =
    result = jnewNamed(TouchButtonDownResource(), "org.allbinary.input.motion.button.TouchButtonDownResource")
    initTouchButtonDownResource(result)

when defined(jStaticCheck):
    proc jStaticCheckTouchButtonDownResource() {.used.} =
        discard TouchButtonDownResource.getInstance()
        discard TouchButtonDownResource.instance


when defined(jClinits):
    proc jclinitTouchButtonDownResource*() =
        discard TouchButtonDownResource.instance


when declared(newTouchButtonDownResourceHook0):
    newTouchButtonDownResourceHook0 = proc (): TouchButtonResource = newTouchButtonDownResource()


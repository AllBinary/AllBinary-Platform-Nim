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
    TouchButtonStartResource* = ref object of TouchButtonResource

proc newTouchButtonStartResource*(): TouchButtonStartResource
proc initTouchButtonStartResource*(this: TouchButtonStartResource)
proc getInstance*(t: typedesc[TouchButtonStartResource]): TouchButtonResource {.discardable.}


var TouchButtonStartResource_instanceValue: TouchButtonResource
var TouchButtonStartResource_instanceSet = false
var TouchButtonStartResource_instanceFailed = false
proc instance*(t: typedesc[TouchButtonStartResource]): TouchButtonResource =
    if not TouchButtonStartResource_instanceSet:
        TouchButtonStartResource_instanceSet = true
        try:
            TouchButtonStartResource_instanceValue = newTouchButtonStartResource()
        except JException:
            TouchButtonStartResource_instanceFailed = true
            raise
    elif TouchButtonStartResource_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TouchButtonStartResource")
    TouchButtonStartResource_instanceValue


proc getInstance*(t: typedesc[TouchButtonStartResource]): TouchButtonResource {.discardable.} =
        return TouchButtonStartResource.instance

proc initTouchButtonStartResource*(this: TouchButtonStartResource) =
        initTouchButtonResource(this, "/touch_button_start_64_by_64.png", "/touch_button_start_hint_64_by_64.png")

proc newTouchButtonStartResource*(): TouchButtonStartResource =
    result = jnewNamed(TouchButtonStartResource(), "org.allbinary.input.motion.button.TouchButtonStartResource")
    initTouchButtonStartResource(result)

when defined(jStaticCheck):
    proc jStaticCheckTouchButtonStartResource() {.used.} =
        discard TouchButtonStartResource.getInstance()
        discard TouchButtonStartResource.instance


when defined(jClinits):
    proc jclinitTouchButtonStartResource*() =
        discard TouchButtonStartResource.instance


when declared(newTouchButtonStartResourceHook0):
    newTouchButtonStartResourceHook0 = proc (): TouchButtonResource = newTouchButtonStartResource()


#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2007 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.input.resource

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/motion/button/TouchButtonResource as TouchButtonResourceModule
export TouchButtonResourceModule

type
    TouchButtonDowngradeResource* = ref object of TouchButtonResource

proc newTouchButtonDowngradeResource*(): TouchButtonDowngradeResource
proc initTouchButtonDowngradeResource*(this: TouchButtonDowngradeResource)
proc getInstance*(t: typedesc[TouchButtonDowngradeResource]): TouchButtonResource {.discardable.}


var TouchButtonDowngradeResource_instanceValue: TouchButtonResource
var TouchButtonDowngradeResource_instanceSet = false
var TouchButtonDowngradeResource_instanceFailed = false
proc instance*(t: typedesc[TouchButtonDowngradeResource]): TouchButtonResource =
    if not TouchButtonDowngradeResource_instanceSet:
        TouchButtonDowngradeResource_instanceSet = true
        try:
            TouchButtonDowngradeResource_instanceValue = newTouchButtonDowngradeResource()
        except JException:
            TouchButtonDowngradeResource_instanceFailed = true
            raise
    elif TouchButtonDowngradeResource_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TouchButtonDowngradeResource")
    TouchButtonDowngradeResource_instanceValue


proc getInstance*(t: typedesc[TouchButtonDowngradeResource]): TouchButtonResource {.discardable.} =
        return TouchButtonDowngradeResource.instance

proc initTouchButtonDowngradeResource*(this: TouchButtonDowngradeResource) =
        initTouchButtonResource(this, "/touch_button_downgrade_64_by_64.png", "/touch_button_downgrade_hint_64_by_64.png")

proc newTouchButtonDowngradeResource*(): TouchButtonDowngradeResource =
    result = jnewNamed(TouchButtonDowngradeResource(), "org.allbinary.game.input.resource.TouchButtonDowngradeResource")
    initTouchButtonDowngradeResource(result)

when defined(jStaticCheck):
    proc jStaticCheckTouchButtonDowngradeResource() {.used.} =
        discard TouchButtonDowngradeResource.getInstance()
        discard TouchButtonDowngradeResource.instance


when defined(jClinits):
    proc jclinitTouchButtonDowngradeResource*() =
        discard TouchButtonDowngradeResource.instance


when declared(newTouchButtonDowngradeResourceHook0):
    newTouchButtonDowngradeResourceHook0 = proc (): TouchButtonResource = newTouchButtonDowngradeResource()


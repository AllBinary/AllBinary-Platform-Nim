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
    TouchButtonUpgradeResource* = ref object of TouchButtonResource

proc newTouchButtonUpgradeResource*(): TouchButtonUpgradeResource
proc initTouchButtonUpgradeResource*(this: TouchButtonUpgradeResource)
proc getInstance*(t: typedesc[TouchButtonUpgradeResource]): TouchButtonResource {.discardable.}


var TouchButtonUpgradeResource_instanceValue: TouchButtonResource
var TouchButtonUpgradeResource_instanceSet = false
var TouchButtonUpgradeResource_instanceFailed = false
proc instance*(t: typedesc[TouchButtonUpgradeResource]): TouchButtonResource =
    if not TouchButtonUpgradeResource_instanceSet:
        TouchButtonUpgradeResource_instanceSet = true
        try:
            TouchButtonUpgradeResource_instanceValue = newTouchButtonUpgradeResource()
        except JException:
            TouchButtonUpgradeResource_instanceFailed = true
            raise
    elif TouchButtonUpgradeResource_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TouchButtonUpgradeResource")
    TouchButtonUpgradeResource_instanceValue


proc getInstance*(t: typedesc[TouchButtonUpgradeResource]): TouchButtonResource {.discardable.} =
        return TouchButtonUpgradeResource.instance

proc initTouchButtonUpgradeResource*(this: TouchButtonUpgradeResource) =
        initTouchButtonResource(this, "/touch_button_upgrade_64_by_64.png", "/touch_button_upgrade_hint_64_by_64.png")

proc newTouchButtonUpgradeResource*(): TouchButtonUpgradeResource =
    result = jnewNamed(TouchButtonUpgradeResource(), "org.allbinary.game.input.resource.TouchButtonUpgradeResource")
    initTouchButtonUpgradeResource(result)

when defined(jStaticCheck):
    proc jStaticCheckTouchButtonUpgradeResource() {.used.} =
        discard TouchButtonUpgradeResource.getInstance()
        discard TouchButtonUpgradeResource.instance


when defined(jClinits):
    proc jclinitTouchButtonUpgradeResource*() =
        discard TouchButtonUpgradeResource.instance


when declared(newTouchButtonUpgradeResourceHook0):
    newTouchButtonUpgradeResourceHook0 = proc (): TouchButtonResource = newTouchButtonUpgradeResource()


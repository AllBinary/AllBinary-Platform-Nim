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
# package org.allbinary.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/AllBinarySensor as AllBinarySensorModule
export AllBinarySensorModule

type
    NoAllBinarySensor* = ref object of AllBinarySensor

proc newNoAllBinarySensor*(): NoAllBinarySensor
proc initNoAllBinarySensor*(this: NoAllBinarySensor)
proc getInstance*(t: typedesc[NoAllBinarySensor]): NoAllBinarySensor {.discardable.}


var NoAllBinarySensor_instanceValue: NoAllBinarySensor
var NoAllBinarySensor_instanceSet = false
var NoAllBinarySensor_instanceFailed = false
proc instance*(t: typedesc[NoAllBinarySensor]): NoAllBinarySensor =
    if not NoAllBinarySensor_instanceSet:
        NoAllBinarySensor_instanceSet = true
        try:
            NoAllBinarySensor_instanceValue = newNoAllBinarySensor()
        except JException:
            NoAllBinarySensor_instanceFailed = true
            raise
    elif NoAllBinarySensor_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NoAllBinarySensor")
    NoAllBinarySensor_instanceValue


proc getInstance*(t: typedesc[NoAllBinarySensor]): NoAllBinarySensor {.discardable.} =
        return NoAllBinarySensor.instance

proc initNoAllBinarySensor*(this: NoAllBinarySensor) =
        initAllBinarySensor(this)
        discard
        discard

proc newNoAllBinarySensor*(): NoAllBinarySensor =
    result = jnewNamed(NoAllBinarySensor(), "org.allbinary.input.NoAllBinarySensor")
    initNoAllBinarySensor(result)

when defined(jStaticCheck):
    proc jStaticCheckNoAllBinarySensor() {.used.} =
        discard NoAllBinarySensor.getInstance()
        discard NoAllBinarySensor.instance


when defined(jClinits):
    proc jclinitNoAllBinarySensor*() =
        discard NoAllBinarySensor.instance


when declared(newNoAllBinarySensorHook0):
    newNoAllBinarySensorHook0 = proc (): AllBinarySensor = newNoAllBinarySensor()


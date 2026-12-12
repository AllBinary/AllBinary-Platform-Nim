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
# package org.allbinary.input.magnetic.field

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/AllBinarySensorListener as AllBinarySensorListenerModule
export AllBinarySensorListenerModule
import org/allbinary/logic/math/Orientation as OrientationModule
export OrientationModule
import org/allbinary/input/magnetic/field/AllBinaryMagneticFieldSensor as AllBinaryMagneticFieldSensorModule
export AllBinaryMagneticFieldSensorModule

type
    NoMagneticFieldSensor* = ref object of AllBinaryMagneticFieldSensor

converter jAsAllBinarySensorListener*(value: NoMagneticFieldSensor): AllBinarySensorListener = cast[AllBinarySensorListener](value)
proc newNoMagneticFieldSensor*(): NoMagneticFieldSensor
method getOrientation*(this: NoMagneticFieldSensor): Orientation {.base, discardable.}
method onSensorChange*(this: NoMagneticFieldSensor)



proc initNoMagneticFieldSensor*(this: NoMagneticFieldSensor) =
    initAllBinaryMagneticFieldSensor(this)

proc newNoMagneticFieldSensor*(): NoMagneticFieldSensor =
    result = jnewNamed(NoMagneticFieldSensor(), "org.allbinary.input.magnetic.field.NoMagneticFieldSensor")
    initNoMagneticFieldSensor(result)

method getOrientation*(this: NoMagneticFieldSensor): Orientation {.base, discardable.} =
        return Orientation.NONE

method onSensorChange*(this: NoMagneticFieldSensor) =
        discard

when declared(newNoMagneticFieldSensorHook0):
    newNoMagneticFieldSensorHook0 = proc (): AllBinaryMagneticFieldSensor = newNoMagneticFieldSensor()


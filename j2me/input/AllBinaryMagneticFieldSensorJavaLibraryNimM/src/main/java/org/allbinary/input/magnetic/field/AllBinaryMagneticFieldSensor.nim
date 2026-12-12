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
import org/allbinary/input/AllBinarySensor as AllBinarySensorModule
export AllBinarySensorModule

type
    AllBinaryMagneticFieldSensor* = ref object of AllBinarySensor

proc newAllBinaryMagneticFieldSensor*(): AllBinaryMagneticFieldSensor
proc initAllBinaryMagneticFieldSensor*(this: AllBinaryMagneticFieldSensor)



proc initAllBinaryMagneticFieldSensor*(this: AllBinaryMagneticFieldSensor) =
        initAllBinarySensor(this)
        discard
        discard

proc newAllBinaryMagneticFieldSensor*(): AllBinaryMagneticFieldSensor =
    result = jnewNamed(AllBinaryMagneticFieldSensor(), "org.allbinary.input.magnetic.field.AllBinaryMagneticFieldSensor")
    initAllBinaryMagneticFieldSensor(result)

when declared(newAllBinaryMagneticFieldSensorHook0):
    newAllBinaryMagneticFieldSensorHook0 = proc (): AllBinarySensor = newAllBinaryMagneticFieldSensor()


#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java

type
    SensorAction* = ref object of JObject
        name*: string

proc newSensorAction*(name: string): SensorAction
proc initSensorAction*(this: SensorAction, name: string)



# Java field initializers run after the base initializer
proc initFieldsSensorAction(this: SensorAction) =
    
    discard

proc initSensorAction*(this: SensorAction, name: string) =
        this.initFieldsSensorAction()
        this.name = name

proc newSensorAction*(name: string): SensorAction =
    result = jnewNamed(SensorAction(), "org.allbinary.game.layer.SensorAction")
    initSensorAction(result, name)


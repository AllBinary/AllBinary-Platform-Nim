#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule

type
    CapitalEvent* = ref object of AllBinaryEventObject
        value*: int32

proc newCapitalEvent*(anyType: JObject): CapitalEvent
proc initCapitalEvent*(this: CapitalEvent, anyType: JObject)
method toString*(this: CapitalEvent): string {.discardable.}
method getValue*(this: CapitalEvent): int32 {.base, discardable.}
method setValue*(this: CapitalEvent, value: int32) {.base.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsCapitalEvent(this: CapitalEvent) =
    this.value = 0
    discard

proc initCapitalEvent*(this: CapitalEvent, anyType: JObject) =
        initAllBinaryEventObject(this, anyType)
        this.initFieldsCapitalEvent()

proc newCapitalEvent*(anyType: JObject): CapitalEvent =
    result = jnewNamed(CapitalEvent(), "org.allbinary.game.layer.capital.event.CapitalEvent")
    initCapitalEvent(result, anyType)

method toString*(this: CapitalEvent): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("CapitalEvent: Value: \n")
        stringBuffer.appendint(this.getValue())
        return stringBuffer.toString()

method getValue*(this: CapitalEvent): int32 {.base, discardable.} =
        return this.value

method setValue*(this: CapitalEvent, value: int32) {.base.} =
        this.value = value

when declared(newCapitalEventHook1):
    newCapitalEventHook1 = proc (anyType: JObject): AllBinaryEventObject = newCapitalEvent(anyType)


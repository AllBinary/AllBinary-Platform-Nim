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
# package org.allbinary.game.layer.capital

{.warning[UnusedImport]: off.}
import allbinary_java

type
    Capital* = ref object of JObject
        value*: int32

proc newCapital*(): Capital
proc initCapital*(this: Capital)
method getTotalMoney*(this: Capital): int32 {.base, discardable.}
method removeMoney*(this: Capital, points: int32) {.base.}
method addMoney*(this: Capital, points: int32) {.base.}



# Java field initializers run after the base initializer
proc initFieldsCapital(this: Capital) =
    this.value = 0
    discard

proc initCapital*(this: Capital) =
        this.initFieldsCapital()
        discard

proc newCapital*(): Capital =
    result = jnewNamed(Capital(), "org.allbinary.game.layer.capital.Capital")
    initCapital(result)

method getTotalMoney*(this: Capital): int32 {.base, discardable.} =
        return this.value

method removeMoney*(this: Capital, points: int32) {.base.} =
        this.value = this.value -% points

method addMoney*(this: Capital, points: int32) {.base.} =
        this.value = this.value +% points


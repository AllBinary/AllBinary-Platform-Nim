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
# package org.allbinary.business.installer

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashMap as HashMapModule
export HashMapModule

type
    Portion* = ref object of JObject
        current*: int32
        total*: int32

proc newPortion*(hashMap: HashMap): Portion
proc initPortion*(this: Portion, hashMap: HashMap)
method getCurrent*(this: Portion): int32 {.base, discardable.}
method getTotal*(this: Portion): int32 {.base, discardable.}



# Java field initializers run after the base initializer
proc initFieldsPortion(this: Portion) =
    
    
    discard

proc initPortion*(this: Portion, hashMap: HashMap) =
        this.initFieldsPortion()
        this.current = jUnboxInteger(hashMap.get("current"))
        this.total = jUnboxInteger(hashMap.get("total"))

proc newPortion*(hashMap: HashMap): Portion =
    result = jnewNamed(Portion(), "org.allbinary.business.installer.Portion")
    initPortion(result, hashMap)

method getCurrent*(this: Portion): int32 {.base, discardable.} =
        return this.current

method getTotal*(this: Portion): int32 {.base, discardable.} =
        return this.total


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
# package org.allbinary.business.user.commerce.money.payment.types

{.warning[UnusedImport]: off.}
import allbinary_java

type
    CheckType* = ref object of JObject
        types*: JArray[string]

proc newCheckType*(): CheckType
proc initCheckType*(this: CheckType)



# Java field initializers run after the base initializer
proc initFieldsCheckType(this: CheckType) =
    this.types = newJArrayFrom[string](["Check", "Money Order", "Cashiers Check"])
    discard

proc initCheckType*(this: CheckType) =
        this.initFieldsCheckType()
        discard

proc newCheckType*(): CheckType =
    result = jnewNamed(CheckType(), "org.allbinary.business.user.commerce.money.payment.types.CheckType")
    initCheckType(result)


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
    TenderType* = ref object of JObject
        name*: string

proc newTenderType*(name: string): TenderType
proc initTenderType*(this: TenderType, name: string)
method isEqual*(this: TenderType, tenderType: TenderType): bool {.base, discardable.}
method toString*(this: TenderType): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsTenderType(this: TenderType) =
    
    discard

proc initTenderType*(this: TenderType, name: string) =
        this.initFieldsTenderType()
        this.name = name

proc newTenderType*(name: string): TenderType =
    result = jnewNamed(TenderType(), "org.allbinary.business.user.commerce.money.payment.types.TenderType")
    initTenderType(result, name)

method isEqual*(this: TenderType, tenderType: TenderType): bool {.base, discardable.} =
        if jCompareTo(this.toString(), tenderType.toString()) == 0:
            return true
        else:
            return false

method toString*(this: TenderType): string {.discardable.} =
        return this.name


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
# package org.allbinary.business.user.commerce.money.payment

{.warning[UnusedImport]: off.}
import allbinary_java

type
    PaymentInterface* = ref object of JObject

proc newPaymentInterface*(): PaymentInterface = PaymentInterface()



method setName*(this: PaymentInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setName")

method setType*(this: PaymentInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setType")

method setExpiration*(this: PaymentInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setExpiration")

method setNumber*(this: PaymentInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setNumber")

method getId*(this: PaymentInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getId")

method getName*(this: PaymentInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method getType*(this: PaymentInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getType")

method getExpiration*(this: PaymentInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getExpiration")

method getEncryption*(this: PaymentInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getEncryption")

method getNumber*(this: PaymentInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getNumber")

method getLastFour*(this: PaymentInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLastFour")

method isDefault*(this: PaymentInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isDefault")


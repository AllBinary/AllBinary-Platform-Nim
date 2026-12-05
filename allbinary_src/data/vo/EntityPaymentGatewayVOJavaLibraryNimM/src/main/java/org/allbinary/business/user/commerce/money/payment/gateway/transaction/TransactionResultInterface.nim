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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    TransactionResultInterface* = ref object of JObject

proc newTransactionResultInterface*(): TransactionResultInterface = TransactionResultInterface()



method toString*(this: TransactionResultInterface): string {.discardable.} =
        raise newJException("AbstractMethodError", "toString")

method getValues*(this: TransactionResultInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getValues")

method getResult*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getResult")

method getPnRef*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPnRef")

method getRespMsg*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getRespMsg")

method getAvsAddr*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getAvsAddr")

method getAvsZip*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getAvsZip")

method getOrigResult*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getOrigResult")

method getStatus*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStatus")

method getFraudCode*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFraudCode")

method getFraudMsg*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFraudMsg")

method getErrCode*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getErrCode")

method getScore*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getScore")

method getReason1*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getReason1")

method getReason2*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getReason2")

method getReason3*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getReason3")

method getException1*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getException1")

method getException2*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getException2")

method getException3*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getException3")

method getException4*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getException4")

method getException5*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getException5")

method getException6*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getException6")

method getException7*(this: TransactionResultInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getException7")


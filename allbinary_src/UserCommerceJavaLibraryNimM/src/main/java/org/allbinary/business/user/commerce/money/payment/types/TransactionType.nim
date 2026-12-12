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
    TransactionType* = ref object of JObject
        name*: string

proc newTransactionType*(name: string): TransactionType
proc initTransactionType*(this: TransactionType, name: string)
method isEqual*(this: TransactionType, transactionType: TransactionType): bool {.base, discardable.}
method toString*(this: TransactionType): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsTransactionType(this: TransactionType) =
    
    discard

proc initTransactionType*(this: TransactionType, name: string) =
        this.initFieldsTransactionType()
        this.name = name

proc newTransactionType*(name: string): TransactionType =
    result = jnewNamed(TransactionType(), "org.allbinary.business.user.commerce.money.payment.types.TransactionType")
    initTransactionType(result, name)

method isEqual*(this: TransactionType, transactionType: TransactionType): bool {.base, discardable.} =
        if jCompareTo(this.toString(), transactionType.toString()) == 0:
            return true
        else:
            return false

method toString*(this: TransactionType): string {.discardable.} =
        return this.name


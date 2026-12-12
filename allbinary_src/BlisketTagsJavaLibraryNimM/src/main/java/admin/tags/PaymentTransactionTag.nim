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
# package admin.tags

{.warning[UnusedImport]: off.}
import allbinary_java
import admin/tags/TableTag as TableTagModule
export TableTagModule

type
    PaymentTransactionTag* = ref object of TableTag

proc newPaymentTransactionTag*(): PaymentTransactionTag
proc initPaymentTransactionTag*(this: PaymentTransactionTag)

import admin/taghelpers/PaymentTransactionHelperFactory as PaymentTransactionHelperFactoryModule
export PaymentTransactionHelperFactoryModule


proc initPaymentTransactionTag*(this: PaymentTransactionTag) =
        initTableTag(this)
        this.setTagHelperFactory(newPaymentTransactionHelperFactory())
        this.setTagRequestHelperFactory(newPaymentTransactionHelperFactory())

proc newPaymentTransactionTag*(): PaymentTransactionTag =
    result = jnewNamed(PaymentTransactionTag(), "admin.tags.PaymentTransactionTag")
    initPaymentTransactionTag(result)

when declared(newPaymentTransactionTagHook0):
    newPaymentTransactionTagHook0 = proc (): TableTag = newPaymentTransactionTag()


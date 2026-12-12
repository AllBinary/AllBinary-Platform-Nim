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
    PaymentTransactionResultTag* = ref object of TableTag

proc newPaymentTransactionResultTag*(): PaymentTransactionResultTag
proc initPaymentTransactionResultTag*(this: PaymentTransactionResultTag)

import admin/taghelpers/PaymentTransactionResultHelperFactory as PaymentTransactionResultHelperFactoryModule
export PaymentTransactionResultHelperFactoryModule


proc initPaymentTransactionResultTag*(this: PaymentTransactionResultTag) =
        initTableTag(this)
        this.setTagHelperFactory(newPaymentTransactionResultHelperFactory())
        this.setTagRequestHelperFactory(newPaymentTransactionResultHelperFactory())

proc newPaymentTransactionResultTag*(): PaymentTransactionResultTag =
    result = jnewNamed(PaymentTransactionResultTag(), "admin.tags.PaymentTransactionResultTag")
    initPaymentTransactionResultTag(result)

when declared(newPaymentTransactionResultTagHook0):
    newPaymentTransactionResultTagHook0 = proc (): TableTag = newPaymentTransactionResultTag()


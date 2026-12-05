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
# package org.allbinary.data.tables.user.commerce.money.payment

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/money/payment/PaymentInterface as PaymentInterfaceModule
export PaymentInterfaceModule
import org/allbinary/data/tables/BasicDataTableInterface as BasicDataTableInterfaceModule
export BasicDataTableInterfaceModule

type
    PaymentEntityInterface* = ref object of BasicDataTableInterface

proc newPaymentEntityInterface*(): PaymentEntityInterface = PaymentEntityInterface()



method getLastId*(this: PaymentEntityInterface, userName: string): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLastId")

method setDefault*(this: PaymentEntityInterface, userName: string, index: int32) {.base.} =
        raise newJException("AbstractMethodError", "setDefault")

method getDefault*(this: PaymentEntityInterface, userName: string): PaymentInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDefault")

method get*(this: PaymentEntityInterface, userName: string): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "get")

method add*(this: PaymentEntityInterface, userName: string, paymentInterface: PaymentInterface) {.base.} =
        raise newJException("AbstractMethodError", "add")

method remove*(this: PaymentEntityInterface, userName: string, index: int32) {.base.} =
        raise newJException("AbstractMethodError", "remove")

method insert*(this: PaymentEntityInterface, values: BasicArrayList) {.base.} =
        raise newJException("AbstractMethodError", "insert")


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
# package org.allbinary.data.tables.user.commerce.money.payment.transaction

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/user/commerce/money/payment/gateway/transaction/TransactionResultInterface as TransactionResultInterfaceModule
export TransactionResultInterfaceModule
import org/allbinary/data/tables/BasicDataTableInterface as BasicDataTableInterfaceModule
export BasicDataTableInterfaceModule

type
    TransactionResultEntityInterface* = ref object of BasicDataTableInterface

proc newTransactionResultEntityInterface*(): TransactionResultEntityInterface = TransactionResultEntityInterface()



method getTransactionResultInterface*(this: TransactionResultEntityInterface, orderNumber: string): TransactionResultInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTransactionResultInterface")

method remove*(this: TransactionResultEntityInterface, userName: string, orderNumber: string) {.base.} =
        raise newJException("AbstractMethodError", "remove")

method add*(this: TransactionResultEntityInterface, userName: string, orderNumber: string, resultInterface: TransactionResultInterface) {.base.} =
        raise newJException("AbstractMethodError", "add")


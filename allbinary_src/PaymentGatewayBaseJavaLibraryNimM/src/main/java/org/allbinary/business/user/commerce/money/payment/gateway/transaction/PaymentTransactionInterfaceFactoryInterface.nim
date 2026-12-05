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
import org/allbinary/business/user/commerce/inventory/order/OrderHistory as OrderHistoryModule
export OrderHistoryModule
import org/allbinary/business/user/commerce/money/payment/types/TenderType as TenderTypeModule
export TenderTypeModule
import org/allbinary/business/user/commerce/money/payment/gateway/transaction/PaymentTransactionInterface as PaymentTransactionInterfaceModule
export PaymentTransactionInterfaceModule

type
    PaymentTransactionInterfaceFactoryInterface* = ref object of JObject

proc newPaymentTransactionInterfaceFactoryInterface*(): PaymentTransactionInterfaceFactoryInterface = PaymentTransactionInterfaceFactoryInterface()



method getInstance*(this: PaymentTransactionInterfaceFactoryInterface, orderHistory: OrderHistory): PaymentTransactionInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

method getSaleTransaction*(this: PaymentTransactionInterfaceFactoryInterface, tenderType: TenderType): PaymentTransactionInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSaleTransaction")

method getCreditTransaction*(this: PaymentTransactionInterfaceFactoryInterface, tenderType: TenderType): PaymentTransactionInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCreditTransaction")

method getAuthorizationTransaction*(this: PaymentTransactionInterfaceFactoryInterface, tenderType: TenderType): PaymentTransactionInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getAuthorizationTransaction")

method getCaptureDelayedTransaction*(this: PaymentTransactionInterfaceFactoryInterface, tenderType: TenderType): PaymentTransactionInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCaptureDelayedTransaction")

method getVoidTransaction*(this: PaymentTransactionInterfaceFactoryInterface, tenderType: TenderType): PaymentTransactionInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getVoidTransaction")

method getInquiryTransaction*(this: PaymentTransactionInterfaceFactoryInterface, tenderType: TenderType): PaymentTransactionInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInquiryTransaction")


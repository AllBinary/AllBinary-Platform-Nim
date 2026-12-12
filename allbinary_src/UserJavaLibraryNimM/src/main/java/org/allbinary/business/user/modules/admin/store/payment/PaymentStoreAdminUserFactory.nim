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
# package org.allbinary.business.user.modules.admin.store.payment

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    PaymentStoreAdminUserFactory* = ref object of UserFactoryInterface

proc newPaymentStoreAdminUserFactory*(): PaymentStoreAdminUserFactory
proc initPaymentStoreAdminUserFactory*(this: PaymentStoreAdminUserFactory)
method getInstance*(this: PaymentStoreAdminUserFactory): UserInterface {.discardable.}
method getInstance*(this: PaymentStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/admin/store/payment/PaymentStoreAdminUser as PaymentStoreAdminUserModule
export PaymentStoreAdminUserModule


proc initPaymentStoreAdminUserFactory*(this: PaymentStoreAdminUserFactory) =
        discard
        discard

proc newPaymentStoreAdminUserFactory*(): PaymentStoreAdminUserFactory =
    result = jnewNamed(PaymentStoreAdminUserFactory(), "org.allbinary.business.user.modules.admin.store.payment.PaymentStoreAdminUserFactory")
    initPaymentStoreAdminUserFactory(result)

method getInstance*(this: PaymentStoreAdminUserFactory): UserInterface {.discardable.} =
        return newPaymentStoreAdminUser()

method getInstance*(this: PaymentStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.} =
        return newPaymentStoreAdminUser(hashMap)


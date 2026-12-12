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
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule

type
    PaymentStoreAdminUser* = ref object of User

proc newPaymentStoreAdminUser*(): PaymentStoreAdminUser
proc newPaymentStoreAdminUser*(userHashMap: HashMap): PaymentStoreAdminUser
proc initPaymentStoreAdminUser*(this: PaymentStoreAdminUser)
proc initPaymentStoreAdminUser*(this: PaymentStoreAdminUser, userHashMap: HashMap)
method validateSession*(this: PaymentStoreAdminUser, weblisketSession: WeblisketSessionInterface)
method updateSession*(this: PaymentStoreAdminUser, weblisketSession: WeblisketSessionInterface)



proc initPaymentStoreAdminUser*(this: PaymentStoreAdminUser) =
        initUser(this)

proc newPaymentStoreAdminUser*(): PaymentStoreAdminUser =
    result = jnewNamed(PaymentStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.payment.PaymentStoreAdminUser")
    initPaymentStoreAdminUser(result)

proc initPaymentStoreAdminUser*(this: PaymentStoreAdminUser, userHashMap: HashMap) =
        initUser(this, userHashMap)

proc newPaymentStoreAdminUser*(userHashMap: HashMap): PaymentStoreAdminUser =
    result = jnewNamed(PaymentStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.payment.PaymentStoreAdminUser")
    initPaymentStoreAdminUser(result, userHashMap)

method validateSession*(this: PaymentStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        jSuperStatement(procCall(User(this).validateSession(weblisketSession)))
        this.updateSession(weblisketSession)

method updateSession*(this: PaymentStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        weblisketSession.setStoreName(this.getPermissions())

when declared(newPaymentStoreAdminUserHook0):
    newPaymentStoreAdminUserHook0 = proc (): User = newPaymentStoreAdminUser()

when declared(newPaymentStoreAdminUserHook1):
    newPaymentStoreAdminUserHook1 = proc (userHashMap: HashMap): User = newPaymentStoreAdminUser(userHashMap)


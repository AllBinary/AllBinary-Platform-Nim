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
# package org.allbinary.business.user.modules.customer.affiliate

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/advertisement/affiliate/sales/AffiliateSales as AffiliateSalesModule
export AffiliateSalesModule
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule

type
    AffiliateUser* = ref object of User
        affiliateSales*: AffiliateSales

proc newAffiliateUser*(): AffiliateUser
proc newAffiliateUser*(userHashMap: HashMap): AffiliateUser
proc initAffiliateUser*(this: AffiliateUser)
proc initAffiliateUser*(this: AffiliateUser, userHashMap: HashMap)
method validateSession*(this: AffiliateUser, weblisketSession: WeblisketSessionInterface)
method updateSession*(this: AffiliateUser, weblisketSession: WeblisketSessionInterface)
method isSessionValid*(this: AffiliateUser): bool {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsAffiliateUser(this: AffiliateUser) =
    
    discard

proc initAffiliateUser*(this: AffiliateUser) =
        initUser(this)
        this.initFieldsAffiliateUser()
        this.affiliateSales = newAffiliateSales()

proc newAffiliateUser*(): AffiliateUser =
    result = jnewNamed(AffiliateUser(), "org.allbinary.business.user.modules.customer.affiliate.AffiliateUser")
    initAffiliateUser(result)

proc initAffiliateUser*(this: AffiliateUser, userHashMap: HashMap) =
        initUser(this, userHashMap)
        this.initFieldsAffiliateUser()
        this.affiliateSales = newAffiliateSales()

proc newAffiliateUser*(userHashMap: HashMap): AffiliateUser =
    result = jnewNamed(AffiliateUser(), "org.allbinary.business.user.modules.customer.affiliate.AffiliateUser")
    initAffiliateUser(result, userHashMap)

method validateSession*(this: AffiliateUser, weblisketSession: WeblisketSessionInterface) =
        jSuperStatement(procCall(User(this).validateSession(weblisketSession)))
        this.updateSession(weblisketSession)

method updateSession*(this: AffiliateUser, weblisketSession: WeblisketSessionInterface) =
        weblisketSession.setStoreName(this.getPermissions())

method isSessionValid*(this: AffiliateUser): bool {.discardable.} =
        return this.affiliateSales.isValid()

when declared(newAffiliateUserHook0):
    newAffiliateUserHook0 = proc (): User = newAffiliateUser()

when declared(newAffiliateUserHook1):
    newAffiliateUserHook1 = proc (userHashMap: HashMap): User = newAffiliateUser(userHashMap)


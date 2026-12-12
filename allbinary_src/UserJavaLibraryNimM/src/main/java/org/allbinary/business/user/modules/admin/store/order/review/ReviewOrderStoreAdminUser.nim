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
# package org.allbinary.business.user.modules.admin.store.order.review

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule

type
    ReviewOrderStoreAdminUser* = ref object of User

proc newReviewOrderStoreAdminUser*(): ReviewOrderStoreAdminUser
proc newReviewOrderStoreAdminUser*(userHashMap: HashMap): ReviewOrderStoreAdminUser
proc initReviewOrderStoreAdminUser*(this: ReviewOrderStoreAdminUser)
proc initReviewOrderStoreAdminUser*(this: ReviewOrderStoreAdminUser, userHashMap: HashMap)
method validateSession*(this: ReviewOrderStoreAdminUser, weblisketSession: WeblisketSessionInterface)
method updateSession*(this: ReviewOrderStoreAdminUser, weblisketSession: WeblisketSessionInterface)



proc initReviewOrderStoreAdminUser*(this: ReviewOrderStoreAdminUser) =
        initUser(this)

proc newReviewOrderStoreAdminUser*(): ReviewOrderStoreAdminUser =
    result = jnewNamed(ReviewOrderStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.order.review.ReviewOrderStoreAdminUser")
    initReviewOrderStoreAdminUser(result)

proc initReviewOrderStoreAdminUser*(this: ReviewOrderStoreAdminUser, userHashMap: HashMap) =
        initUser(this, userHashMap)

proc newReviewOrderStoreAdminUser*(userHashMap: HashMap): ReviewOrderStoreAdminUser =
    result = jnewNamed(ReviewOrderStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.order.review.ReviewOrderStoreAdminUser")
    initReviewOrderStoreAdminUser(result, userHashMap)

method validateSession*(this: ReviewOrderStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        jSuperStatement(procCall(User(this).validateSession(weblisketSession)))
        this.updateSession(weblisketSession)

method updateSession*(this: ReviewOrderStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        weblisketSession.setStoreName(this.getPermissions())

when declared(newReviewOrderStoreAdminUserHook0):
    newReviewOrderStoreAdminUserHook0 = proc (): User = newReviewOrderStoreAdminUser()

when declared(newReviewOrderStoreAdminUserHook1):
    newReviewOrderStoreAdminUserHook1 = proc (userHashMap: HashMap): User = newReviewOrderStoreAdminUser(userHashMap)


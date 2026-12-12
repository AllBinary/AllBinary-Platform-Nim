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
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    ReviewOrderStoreAdminUserFactory* = ref object of UserFactoryInterface

proc newReviewOrderStoreAdminUserFactory*(): ReviewOrderStoreAdminUserFactory
proc initReviewOrderStoreAdminUserFactory*(this: ReviewOrderStoreAdminUserFactory)
method getInstance*(this: ReviewOrderStoreAdminUserFactory): UserInterface {.discardable.}
method getInstance*(this: ReviewOrderStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/admin/store/order/review/ReviewOrderStoreAdminUser as ReviewOrderStoreAdminUserModule
export ReviewOrderStoreAdminUserModule


proc initReviewOrderStoreAdminUserFactory*(this: ReviewOrderStoreAdminUserFactory) =
        discard
        discard

proc newReviewOrderStoreAdminUserFactory*(): ReviewOrderStoreAdminUserFactory =
    result = jnewNamed(ReviewOrderStoreAdminUserFactory(), "org.allbinary.business.user.modules.admin.store.order.review.ReviewOrderStoreAdminUserFactory")
    initReviewOrderStoreAdminUserFactory(result)

method getInstance*(this: ReviewOrderStoreAdminUserFactory): UserInterface {.discardable.} =
        return newReviewOrderStoreAdminUser()

method getInstance*(this: ReviewOrderStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.} =
        return newReviewOrderStoreAdminUser(hashMap)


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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    AffiliateUserFactory* = ref object of UserFactoryInterface

proc newAffiliateUserFactory*(): AffiliateUserFactory
proc initAffiliateUserFactory*(this: AffiliateUserFactory)
method getInstance*(this: AffiliateUserFactory): UserInterface {.discardable.}
method getInstance*(this: AffiliateUserFactory, hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/customer/affiliate/AffiliateUser as AffiliateUserModule
export AffiliateUserModule


proc initAffiliateUserFactory*(this: AffiliateUserFactory) =
        discard
        discard

proc newAffiliateUserFactory*(): AffiliateUserFactory =
    result = jnewNamed(AffiliateUserFactory(), "org.allbinary.business.user.modules.customer.affiliate.AffiliateUserFactory")
    initAffiliateUserFactory(result)

method getInstance*(this: AffiliateUserFactory): UserInterface {.discardable.} =
        return newAffiliateUser()

method getInstance*(this: AffiliateUserFactory, hashMap: HashMap): UserInterface {.discardable.} =
        return newAffiliateUser(hashMap)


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
# package org.allbinary.business.user.modules.customer.wholesale

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    WholesaleUserFactory* = ref object of UserFactoryInterface

proc newWholesaleUserFactory*(): WholesaleUserFactory
proc initWholesaleUserFactory*(this: WholesaleUserFactory)
method getInstance*(this: WholesaleUserFactory): UserInterface {.discardable.}
method getInstance*(this: WholesaleUserFactory, hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/customer/wholesale/WholesaleUser as WholesaleUserModule
export WholesaleUserModule


proc initWholesaleUserFactory*(this: WholesaleUserFactory) =
        discard
        discard

proc newWholesaleUserFactory*(): WholesaleUserFactory =
    result = jnewNamed(WholesaleUserFactory(), "org.allbinary.business.user.modules.customer.wholesale.WholesaleUserFactory")
    initWholesaleUserFactory(result)

method getInstance*(this: WholesaleUserFactory): UserInterface {.discardable.} =
        return newWholesaleUser()

method getInstance*(this: WholesaleUserFactory, hashMap: HashMap): UserInterface {.discardable.} =
        return newWholesaleUser(hashMap)


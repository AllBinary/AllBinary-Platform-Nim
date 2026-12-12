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
# package org.allbinary.business.user.modules.customer.subscriber

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    SubscriberUserFactory* = ref object of UserFactoryInterface

proc newSubscriberUserFactory*(): SubscriberUserFactory
proc initSubscriberUserFactory*(this: SubscriberUserFactory)
method getInstance*(this: SubscriberUserFactory): UserInterface {.discardable.}
method getInstance*(this: SubscriberUserFactory, hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/customer/subscriber/SubscriberUser as SubscriberUserModule
export SubscriberUserModule


proc initSubscriberUserFactory*(this: SubscriberUserFactory) =
        discard
        discard

proc newSubscriberUserFactory*(): SubscriberUserFactory =
    result = jnewNamed(SubscriberUserFactory(), "org.allbinary.business.user.modules.customer.subscriber.SubscriberUserFactory")
    initSubscriberUserFactory(result)

method getInstance*(this: SubscriberUserFactory): UserInterface {.discardable.} =
        return newSubscriberUser()

method getInstance*(this: SubscriberUserFactory, hashMap: HashMap): UserInterface {.discardable.} =
        return newSubscriberUser(hashMap)


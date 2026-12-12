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
# package org.allbinary.business.user.modules

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    UserFactory* = ref object of UserFactoryInterface

proc newUserFactory*(): UserFactory
proc initUserFactory*(this: UserFactory)
method getInstance*(this: UserFactory, hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/User as UserModule
export UserModule


proc initUserFactory*(this: UserFactory) =
        discard
        discard

proc newUserFactory*(): UserFactory =
    result = jnewNamed(UserFactory(), "org.allbinary.business.user.modules.UserFactory")
    initUserFactory(result)

method getInstance*(this: UserFactory, hashMap: HashMap): UserInterface {.discardable.} =
        return newUser(hashMap)


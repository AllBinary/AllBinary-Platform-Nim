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
# package org.allbinary.business.user.modules.admin

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    AdminUserFactory* = ref object of UserFactoryInterface

proc newAdminUserFactory*(): AdminUserFactory
proc initAdminUserFactory*(this: AdminUserFactory)
method getInstance*(this: AdminUserFactory): UserInterface {.discardable.}
method getInstance*(this: AdminUserFactory, hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/admin/AdminUser as AdminUserModule
export AdminUserModule


proc initAdminUserFactory*(this: AdminUserFactory) =
        discard
        discard

proc newAdminUserFactory*(): AdminUserFactory =
    result = jnewNamed(AdminUserFactory(), "org.allbinary.business.user.modules.admin.AdminUserFactory")
    initAdminUserFactory(result)

method getInstance*(this: AdminUserFactory): UserInterface {.discardable.} =
        return newAdminUser()

method getInstance*(this: AdminUserFactory, hashMap: HashMap): UserInterface {.discardable.} =
        return newAdminUser(hashMap)


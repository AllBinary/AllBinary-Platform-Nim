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
# package org.allbinary.business.user.modules.admin.store.web

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    WebStoreAdminUserFactory* = ref object of UserFactoryInterface

proc newWebStoreAdminUserFactory*(): WebStoreAdminUserFactory
proc initWebStoreAdminUserFactory*(this: WebStoreAdminUserFactory)
method getInstance*(this: WebStoreAdminUserFactory): UserInterface {.discardable.}
method getInstance*(this: WebStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/admin/store/web/WebStoreAdminUser as WebStoreAdminUserModule
export WebStoreAdminUserModule


proc initWebStoreAdminUserFactory*(this: WebStoreAdminUserFactory) =
        discard
        discard

proc newWebStoreAdminUserFactory*(): WebStoreAdminUserFactory =
    result = jnewNamed(WebStoreAdminUserFactory(), "org.allbinary.business.user.modules.admin.store.web.WebStoreAdminUserFactory")
    initWebStoreAdminUserFactory(result)

method getInstance*(this: WebStoreAdminUserFactory): UserInterface {.discardable.} =
        return newWebStoreAdminUser()

method getInstance*(this: WebStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.} =
        return newWebStoreAdminUser(hashMap)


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
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule

type
    WebStoreAdminUser* = ref object of User

proc newWebStoreAdminUser*(): WebStoreAdminUser
proc newWebStoreAdminUser*(userHashMap: HashMap): WebStoreAdminUser
proc initWebStoreAdminUser*(this: WebStoreAdminUser)
proc initWebStoreAdminUser*(this: WebStoreAdminUser, userHashMap: HashMap)
method validateSession*(this: WebStoreAdminUser, weblisketSession: WeblisketSessionInterface)
method updateSession*(this: WebStoreAdminUser, weblisketSession: WeblisketSessionInterface)



proc initWebStoreAdminUser*(this: WebStoreAdminUser) =
        initUser(this)

proc newWebStoreAdminUser*(): WebStoreAdminUser =
    result = jnewNamed(WebStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.web.WebStoreAdminUser")
    initWebStoreAdminUser(result)

proc initWebStoreAdminUser*(this: WebStoreAdminUser, userHashMap: HashMap) =
        initUser(this, userHashMap)

proc newWebStoreAdminUser*(userHashMap: HashMap): WebStoreAdminUser =
    result = jnewNamed(WebStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.web.WebStoreAdminUser")
    initWebStoreAdminUser(result, userHashMap)

method validateSession*(this: WebStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        jSuperStatement(procCall(User(this).validateSession(weblisketSession)))
        this.updateSession(weblisketSession)

method updateSession*(this: WebStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        weblisketSession.setStoreName(this.getPermissions())

when declared(newWebStoreAdminUserHook0):
    newWebStoreAdminUserHook0 = proc (): User = newWebStoreAdminUser()

when declared(newWebStoreAdminUserHook1):
    newWebStoreAdminUserHook1 = proc (userHashMap: HashMap): User = newWebStoreAdminUser(userHashMap)


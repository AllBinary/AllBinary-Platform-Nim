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
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule

type
    AdminUser* = ref object of User

proc newAdminUser*(): AdminUser
proc newAdminUser*(userHashMap: HashMap): AdminUser
proc initAdminUser*(this: AdminUser)
proc initAdminUser*(this: AdminUser, userHashMap: HashMap)
method validateSession*(this: AdminUser, weblisketSession: WeblisketSessionInterface)
method updateSession*(this: AdminUser, weblisketSession: WeblisketSessionInterface)



proc initAdminUser*(this: AdminUser) =
        initUser(this)

proc newAdminUser*(): AdminUser =
    result = jnewNamed(AdminUser(), "org.allbinary.business.user.modules.admin.AdminUser")
    initAdminUser(result)

proc initAdminUser*(this: AdminUser, userHashMap: HashMap) =
        initUser(this, userHashMap)

proc newAdminUser*(userHashMap: HashMap): AdminUser =
    result = jnewNamed(AdminUser(), "org.allbinary.business.user.modules.admin.AdminUser")
    initAdminUser(result, userHashMap)

method validateSession*(this: AdminUser, weblisketSession: WeblisketSessionInterface) =
        jSuperStatement(procCall(User(this).validateSession(weblisketSession)))
        this.updateSession(weblisketSession)

method updateSession*(this: AdminUser, weblisketSession: WeblisketSessionInterface) =
        weblisketSession.setStoreName(this.getPermissions())

when declared(newAdminUserHook0):
    newAdminUserHook0 = proc (): User = newAdminUser()

when declared(newAdminUserHook1):
    newAdminUserHook1 = proc (userHashMap: HashMap): User = newAdminUser(userHashMap)


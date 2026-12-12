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
# package org.allbinary.business.user.modules.admin.store.web.view.editor

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule

type
    ViewEditorWebStoreAdminUser* = ref object of User

proc newViewEditorWebStoreAdminUser*(): ViewEditorWebStoreAdminUser
proc newViewEditorWebStoreAdminUser*(userHashMap: HashMap): ViewEditorWebStoreAdminUser
proc initViewEditorWebStoreAdminUser*(this: ViewEditorWebStoreAdminUser)
proc initViewEditorWebStoreAdminUser*(this: ViewEditorWebStoreAdminUser, userHashMap: HashMap)
method validateSession*(this: ViewEditorWebStoreAdminUser, weblisketSession: WeblisketSessionInterface)
method updateSession*(this: ViewEditorWebStoreAdminUser, weblisketSession: WeblisketSessionInterface)



proc initViewEditorWebStoreAdminUser*(this: ViewEditorWebStoreAdminUser) =
        initUser(this)

proc newViewEditorWebStoreAdminUser*(): ViewEditorWebStoreAdminUser =
    result = jnewNamed(ViewEditorWebStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.web.view.editor.ViewEditorWebStoreAdminUser")
    initViewEditorWebStoreAdminUser(result)

proc initViewEditorWebStoreAdminUser*(this: ViewEditorWebStoreAdminUser, userHashMap: HashMap) =
        initUser(this, userHashMap)

proc newViewEditorWebStoreAdminUser*(userHashMap: HashMap): ViewEditorWebStoreAdminUser =
    result = jnewNamed(ViewEditorWebStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.web.view.editor.ViewEditorWebStoreAdminUser")
    initViewEditorWebStoreAdminUser(result, userHashMap)

method validateSession*(this: ViewEditorWebStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        jSuperStatement(procCall(User(this).validateSession(weblisketSession)))
        this.updateSession(weblisketSession)

method updateSession*(this: ViewEditorWebStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        weblisketSession.setStoreName(this.getPermissions())

when declared(newViewEditorWebStoreAdminUserHook0):
    newViewEditorWebStoreAdminUserHook0 = proc (): User = newViewEditorWebStoreAdminUser()

when declared(newViewEditorWebStoreAdminUserHook1):
    newViewEditorWebStoreAdminUserHook1 = proc (userHashMap: HashMap): User = newViewEditorWebStoreAdminUser(userHashMap)


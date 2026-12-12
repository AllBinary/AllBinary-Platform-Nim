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
# package org.allbinary.business.user.modules.admin.store.web.wizard

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule

type
    WizardWebStoreAdminUser* = ref object of User

proc newWizardWebStoreAdminUser*(): WizardWebStoreAdminUser
proc newWizardWebStoreAdminUser*(userHashMap: HashMap): WizardWebStoreAdminUser
proc initWizardWebStoreAdminUser*(this: WizardWebStoreAdminUser)
proc initWizardWebStoreAdminUser*(this: WizardWebStoreAdminUser, userHashMap: HashMap)
method validateSession*(this: WizardWebStoreAdminUser, weblisketSession: WeblisketSessionInterface)
method updateSession*(this: WizardWebStoreAdminUser, weblisketSession: WeblisketSessionInterface)



proc initWizardWebStoreAdminUser*(this: WizardWebStoreAdminUser) =
        initUser(this)

proc newWizardWebStoreAdminUser*(): WizardWebStoreAdminUser =
    result = jnewNamed(WizardWebStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.web.wizard.WizardWebStoreAdminUser")
    initWizardWebStoreAdminUser(result)

proc initWizardWebStoreAdminUser*(this: WizardWebStoreAdminUser, userHashMap: HashMap) =
        initUser(this, userHashMap)

proc newWizardWebStoreAdminUser*(userHashMap: HashMap): WizardWebStoreAdminUser =
    result = jnewNamed(WizardWebStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.web.wizard.WizardWebStoreAdminUser")
    initWizardWebStoreAdminUser(result, userHashMap)

method validateSession*(this: WizardWebStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        jSuperStatement(procCall(User(this).validateSession(weblisketSession)))
        this.updateSession(weblisketSession)

method updateSession*(this: WizardWebStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        weblisketSession.setStoreName(this.getPermissions())

when declared(newWizardWebStoreAdminUserHook0):
    newWizardWebStoreAdminUserHook0 = proc (): User = newWizardWebStoreAdminUser()

when declared(newWizardWebStoreAdminUserHook1):
    newWizardWebStoreAdminUserHook1 = proc (userHashMap: HashMap): User = newWizardWebStoreAdminUser(userHashMap)


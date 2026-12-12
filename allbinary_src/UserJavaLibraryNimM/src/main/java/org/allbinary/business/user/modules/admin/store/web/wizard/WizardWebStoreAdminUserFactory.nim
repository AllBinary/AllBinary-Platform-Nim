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
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    WizardWebStoreAdminUserFactory* = ref object of UserFactoryInterface

proc newWizardWebStoreAdminUserFactory*(): WizardWebStoreAdminUserFactory
proc initWizardWebStoreAdminUserFactory*(this: WizardWebStoreAdminUserFactory)
method getInstance*(this: WizardWebStoreAdminUserFactory): UserInterface {.discardable.}
method getInstance*(this: WizardWebStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/admin/store/web/wizard/WizardWebStoreAdminUser as WizardWebStoreAdminUserModule
export WizardWebStoreAdminUserModule


proc initWizardWebStoreAdminUserFactory*(this: WizardWebStoreAdminUserFactory) =
        discard
        discard

proc newWizardWebStoreAdminUserFactory*(): WizardWebStoreAdminUserFactory =
    result = jnewNamed(WizardWebStoreAdminUserFactory(), "org.allbinary.business.user.modules.admin.store.web.wizard.WizardWebStoreAdminUserFactory")
    initWizardWebStoreAdminUserFactory(result)

method getInstance*(this: WizardWebStoreAdminUserFactory): UserInterface {.discardable.} =
        return newWizardWebStoreAdminUser()

method getInstance*(this: WizardWebStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.} =
        return newWizardWebStoreAdminUser(hashMap)


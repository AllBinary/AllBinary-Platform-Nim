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
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    ViewEditorWebStoreAdminUserFactory* = ref object of UserFactoryInterface

proc newViewEditorWebStoreAdminUserFactory*(): ViewEditorWebStoreAdminUserFactory
proc initViewEditorWebStoreAdminUserFactory*(this: ViewEditorWebStoreAdminUserFactory)
method getInstance*(this: ViewEditorWebStoreAdminUserFactory): UserInterface {.discardable.}
method getInstance*(this: ViewEditorWebStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/admin/store/web/view/editor/ViewEditorWebStoreAdminUser as ViewEditorWebStoreAdminUserModule
export ViewEditorWebStoreAdminUserModule


proc initViewEditorWebStoreAdminUserFactory*(this: ViewEditorWebStoreAdminUserFactory) =
        discard
        discard

proc newViewEditorWebStoreAdminUserFactory*(): ViewEditorWebStoreAdminUserFactory =
    result = jnewNamed(ViewEditorWebStoreAdminUserFactory(), "org.allbinary.business.user.modules.admin.store.web.view.editor.ViewEditorWebStoreAdminUserFactory")
    initViewEditorWebStoreAdminUserFactory(result)

method getInstance*(this: ViewEditorWebStoreAdminUserFactory): UserInterface {.discardable.} =
        return newViewEditorWebStoreAdminUser()

method getInstance*(this: ViewEditorWebStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.} =
        return newViewEditorWebStoreAdminUser(hashMap)


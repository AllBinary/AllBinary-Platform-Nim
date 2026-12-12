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
# package org.allbinary.business.user.modules.admin.store.web.workflow.editor

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    WorkflowEditorWebStoreAdminUserFactory* = ref object of UserFactoryInterface

proc newWorkflowEditorWebStoreAdminUserFactory*(): WorkflowEditorWebStoreAdminUserFactory
proc initWorkflowEditorWebStoreAdminUserFactory*(this: WorkflowEditorWebStoreAdminUserFactory)
method getInstance*(this: WorkflowEditorWebStoreAdminUserFactory): UserInterface {.discardable.}
method getInstance*(this: WorkflowEditorWebStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/modules/admin/store/web/workflow/editor/WorkflowEditorWebStoreAdminUser as WorkflowEditorWebStoreAdminUserModule
export WorkflowEditorWebStoreAdminUserModule


proc initWorkflowEditorWebStoreAdminUserFactory*(this: WorkflowEditorWebStoreAdminUserFactory) =
        discard
        discard

proc newWorkflowEditorWebStoreAdminUserFactory*(): WorkflowEditorWebStoreAdminUserFactory =
    result = jnewNamed(WorkflowEditorWebStoreAdminUserFactory(), "org.allbinary.business.user.modules.admin.store.web.workflow.editor.WorkflowEditorWebStoreAdminUserFactory")
    initWorkflowEditorWebStoreAdminUserFactory(result)

method getInstance*(this: WorkflowEditorWebStoreAdminUserFactory): UserInterface {.discardable.} =
        return newWorkflowEditorWebStoreAdminUser()

method getInstance*(this: WorkflowEditorWebStoreAdminUserFactory, hashMap: HashMap): UserInterface {.discardable.} =
        return newWorkflowEditorWebStoreAdminUser(hashMap)


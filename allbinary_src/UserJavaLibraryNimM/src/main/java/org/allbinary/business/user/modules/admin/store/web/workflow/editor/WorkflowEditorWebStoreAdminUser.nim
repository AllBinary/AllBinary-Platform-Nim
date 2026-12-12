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
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule

type
    WorkflowEditorWebStoreAdminUser* = ref object of User

proc newWorkflowEditorWebStoreAdminUser*(): WorkflowEditorWebStoreAdminUser
proc newWorkflowEditorWebStoreAdminUser*(userHashMap: HashMap): WorkflowEditorWebStoreAdminUser
proc initWorkflowEditorWebStoreAdminUser*(this: WorkflowEditorWebStoreAdminUser)
proc initWorkflowEditorWebStoreAdminUser*(this: WorkflowEditorWebStoreAdminUser, userHashMap: HashMap)
method validateSession*(this: WorkflowEditorWebStoreAdminUser, weblisketSession: WeblisketSessionInterface)
method updateSession*(this: WorkflowEditorWebStoreAdminUser, weblisketSession: WeblisketSessionInterface)



proc initWorkflowEditorWebStoreAdminUser*(this: WorkflowEditorWebStoreAdminUser) =
        initUser(this)

proc newWorkflowEditorWebStoreAdminUser*(): WorkflowEditorWebStoreAdminUser =
    result = jnewNamed(WorkflowEditorWebStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.web.workflow.editor.WorkflowEditorWebStoreAdminUser")
    initWorkflowEditorWebStoreAdminUser(result)

proc initWorkflowEditorWebStoreAdminUser*(this: WorkflowEditorWebStoreAdminUser, userHashMap: HashMap) =
        initUser(this, userHashMap)

proc newWorkflowEditorWebStoreAdminUser*(userHashMap: HashMap): WorkflowEditorWebStoreAdminUser =
    result = jnewNamed(WorkflowEditorWebStoreAdminUser(), "org.allbinary.business.user.modules.admin.store.web.workflow.editor.WorkflowEditorWebStoreAdminUser")
    initWorkflowEditorWebStoreAdminUser(result, userHashMap)

method validateSession*(this: WorkflowEditorWebStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        jSuperStatement(procCall(User(this).validateSession(weblisketSession)))
        this.updateSession(weblisketSession)

method updateSession*(this: WorkflowEditorWebStoreAdminUser, weblisketSession: WeblisketSessionInterface) =
        weblisketSession.setStoreName(this.getPermissions())

when declared(newWorkflowEditorWebStoreAdminUserHook0):
    newWorkflowEditorWebStoreAdminUserHook0 = proc (): User = newWorkflowEditorWebStoreAdminUser()

when declared(newWorkflowEditorWebStoreAdminUserHook1):
    newWorkflowEditorWebStoreAdminUserHook1 = proc (userHashMap: HashMap): User = newWorkflowEditorWebStoreAdminUser(userHashMap)


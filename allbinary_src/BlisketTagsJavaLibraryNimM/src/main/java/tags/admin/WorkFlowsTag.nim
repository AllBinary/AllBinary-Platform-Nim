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
# package tags.admin

{.warning[UnusedImport]: off.}
import allbinary_java
import tags/StoreValidationTransformTag as StoreValidationTransformTagModule
export StoreValidationTransformTagModule

type
    WorkFlowsTag* = ref object of StoreValidationTransformTag

proc newWorkFlowsTag*(): WorkFlowsTag
proc initWorkFlowsTag*(this: WorkFlowsTag)
method doStartTag*(this: WorkFlowsTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module


proc initWorkFlowsTag*(this: WorkFlowsTag) =
        initStoreValidationTransformTag(this)
        discard
        discard

proc newWorkFlowsTag*(): WorkFlowsTag =
    result = jnewNamed(WorkFlowsTag(), "tags.admin.WorkFlowsTag")
    initWorkFlowsTag(result)

method doStartTag*(this: WorkFlowsTag): int32 {.discardable.} =
        try:
            if (not jIsNil(this.getCommand())):
                if this.getCommand().compareTo(GLOBALS2.NEW) == 0:
                    this.setName("New WorkFlow View")
                    this.setObjectFile("views.admin.workflow.NewView")
                    discard
                elif this.getCommand().compareTo(this.commonStrings.INSERT) == 0:
                    this.setName("Add Validation WorkFlow View")
                    this.setObjectFile("views.admin.workflow.AddValidationView")
                    discard
                elif this.getCommand().compareTo(GLOBALS2.VIEW) == 0:
                    this.setName("Validation WorkFlow View")
                    this.setObjectFile("views.admin.workflow.WorkflowsValidationView")
                    discard
                elif this.getCommand().compareTo(GLOBALS2.EDIT) == 0:
                    this.setName("Validation WorkFlow View")
                    this.setObjectFile("views.admin.workflow.EditValidationView")
                    discard
                elif this.getCommand().compareTo(this.commonStrings.UPDATE) == 0:
                    this.setName("Update Validation WorkFlow View")
                    this.setObjectFile("views.admin.workflow.UpdateValidationView")
                    discard
                elif this.getCommand().compareTo(this.commonStrings.DELETE) == 0:
                    this.setName("Delete Validation WorkFlow View")
                    this.setObjectFile("views.admin.workflow.DeleteValidationView")
                    discard
                elif this.getCommand().compareTo(GLOBALS2.BACKUP) == 0:
                    raise newJException("Exception", "View not implemented")
                elif this.getCommand().compareTo(GLOBALS2.RESTORE) == 0:
                    raise newJException("Exception", "View not implemented")
                elif this.getCommand().compareTo(this.commonStrings.DROP) == 0:
                    raise newJException("Exception", "View not implemented")
                elif this.getCommand().compareTo(this.commonStrings.CREATE) == 0:
                    raise newJException("Exception", "View not implemented")
                else:
                    raise newJException("Exception", jstr("No Such View Command: ") & jstr(this.getCommand()))
                return procCall(StoreValidationTransformTag(this).doStartTag())
            raise newJException("Exception", "Command Null")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
            return StoreValidationTransformTag.SKIP_BODY

when declared(newWorkFlowsTagHook0):
    newWorkFlowsTagHook0 = proc (): StoreValidationTransformTag = newWorkFlowsTag()


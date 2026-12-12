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
# package admin.tags

{.warning[UnusedImport]: off.}
import allbinary_java
import admin/tags/TableTag as TableTagModule
export TableTagModule

type
    WorkFlowTag* = ref object of TableTag

proc newWorkFlowTag*(): WorkFlowTag
proc initWorkFlowTag*(this: WorkFlowTag)

import admin/taghelpers/WorkFlowHelperFactory as WorkFlowHelperFactoryModule
export WorkFlowHelperFactoryModule


proc initWorkFlowTag*(this: WorkFlowTag) =
        initTableTag(this)
        this.setTagHelperFactory(newWorkFlowHelperFactory())
        this.setTagRequestHelperFactory(newWorkFlowHelperFactory())

proc newWorkFlowTag*(): WorkFlowTag =
    result = jnewNamed(WorkFlowTag(), "admin.tags.WorkFlowTag")
    initWorkFlowTag(result)

when declared(newWorkFlowTagHook0):
    newWorkFlowTagHook0 = proc (): TableTag = newWorkFlowTag()


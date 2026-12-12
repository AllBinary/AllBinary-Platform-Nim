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
# package tags.workflow.processing.basic

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/StoreWorkFlowTag as StoreWorkFlowTagModule
export StoreWorkFlowTagModule

#and remove the hidden fields
type
    BasicWorkFlowTag* = ref object of StoreWorkFlowTag
        logUtilOfBasicWorkFlowTag*: LogUtil

proc newBasicWorkFlowTag*(): BasicWorkFlowTag
proc initBasicWorkFlowTag*(this: BasicWorkFlowTag)
method doStartTag*(this: BasicWorkFlowTag): int32 {.discardable.}

import org/allbinary/business/DynamicObjectData as DynamicObjectDataModule
export DynamicObjectDataModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicWorkFlowTag(this: BasicWorkFlowTag) =
    this.logUtilOfBasicWorkFlowTag = LogUtil.getInstance()
    discard

proc initBasicWorkFlowTag*(this: BasicWorkFlowTag) =
        initStoreWorkFlowTag(this)
        this.initFieldsBasicWorkFlowTag()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
            this.logUtilOfBasicWorkFlowTag.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)

proc newBasicWorkFlowTag*(): BasicWorkFlowTag =
    result = jnewNamed(BasicWorkFlowTag(), "tags.workflow.processing.basic.BasicWorkFlowTag")
    initBasicWorkFlowTag(result)

method doStartTag*(this: BasicWorkFlowTag): int32 {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                this.logUtilOfBasicWorkFlowTag.putF(this.commonStrings.START, this, this.tagStrings.DO_START_TAG)
            this.getPropertiesHashMap().put(DynamicObjectData.NAME, "workflows.template.data.BasicStoreWorkFlow")
            return procCall(StoreWorkFlowTag(this).doStartTag())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
            return StoreWorkFlowTag.SKIP_BODY

when declared(newBasicWorkFlowTagHook0):
    newBasicWorkFlowTagHook0 = proc (): StoreWorkFlowTag = newBasicWorkFlowTag()


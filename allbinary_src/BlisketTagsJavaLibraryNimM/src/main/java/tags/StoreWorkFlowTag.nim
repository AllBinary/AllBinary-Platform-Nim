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
# package tags

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/reflect/Method as MethodModule
export MethodModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/HelperTag as HelperTagModule
export HelperTagModule

#and hidden field removal
type
    StoreWorkFlowTag* = ref object of HelperTag
        logUtilOfStoreWorkFlowTag*: LogUtil
        viewName*: string
        viewFile*: string

proc newStoreWorkFlowTag*(): StoreWorkFlowTag
proc initStoreWorkFlowTag*(this: StoreWorkFlowTag)
method setName*(this: StoreWorkFlowTag, value: string)
method process*(this: StoreWorkFlowTag): int32 {.discardable.}
method doStartTag*(this: StoreWorkFlowTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule
import taghelpers/StoreTagWorkFlowHelperFactory as StoreTagWorkFlowHelperFactoryModule
export StoreTagWorkFlowHelperFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsStoreWorkFlowTag(this: StoreWorkFlowTag) =
    this.logUtilOfStoreWorkFlowTag = LogUtil.getInstance()
    this.viewName = ""
    this.viewFile = ""
    discard

proc initStoreWorkFlowTag*(this: StoreWorkFlowTag) =
        initHelperTag(this, newStoreTagWorkFlowHelperFactory())
        this.initFieldsStoreWorkFlowTag()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
            this.logUtilOfStoreWorkFlowTag.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)

proc newStoreWorkFlowTag*(): StoreWorkFlowTag =
    result = jnewNamed(StoreWorkFlowTag(), "tags.StoreWorkFlowTag")
    initStoreWorkFlowTag(result)

method setName*(this: StoreWorkFlowTag, value: string) =
        this.viewName = value
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().NAME, this.viewName)

method process*(this: StoreWorkFlowTag): int32 {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                this.logUtilOfStoreWorkFlowTag.putF(this.commonStrings.START, this, this.commonStrings.PROCESS)
            var helperClass: string = jClassName(this.getHelper())
            var `method`: Method = helperClass.getMethod(this.commonStrings.PROCESS, nil)
            var jresult: int32 = jUnboxInteger(`method`.invoke(this.getHelper(), nil))
            return jresult.intValue()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfStoreWorkFlowTag.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
            raise e

method doStartTag*(this: StoreWorkFlowTag): int32 {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                this.logUtilOfStoreWorkFlowTag.putF(this.commonStrings.START, this, this.tagStrings.DO_START_TAG)
            this.setHelper()
            return this.process()
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e)
                return HelperTag.SKIP_BODY
            else:
                let e = jexception
                AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
                return HelperTag.SKIP_BODY

when declared(newStoreWorkFlowTagHook0):
    newStoreWorkFlowTagHook0 = proc (): HelperTag = newStoreWorkFlowTag()


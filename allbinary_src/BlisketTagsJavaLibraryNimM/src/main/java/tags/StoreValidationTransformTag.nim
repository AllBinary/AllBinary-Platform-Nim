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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/ValidationTransformTag as ValidationTransformTagModule
export ValidationTransformTagModule

type
    StoreValidationTransformTag* = ref object of ValidationTransformTag
        logUtilOfStoreValidationTransformTag*: LogUtil
        storeNameOfStoreValidationTransformTag*: string

proc newStoreValidationTransformTag*(): StoreValidationTransformTag
proc initStoreValidationTransformTag*(this: StoreValidationTransformTag)
method setStoreName*(this: StoreValidationTransformTag, value: string)
method doStartTag*(this: StoreValidationTransformTag): int32 {.discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsStoreValidationTransformTag(this: StoreValidationTransformTag) =
    this.logUtilOfStoreValidationTransformTag = LogUtil.getInstance()
    this.storeNameOfStoreValidationTransformTag = ""
    discard

proc initStoreValidationTransformTag*(this: StoreValidationTransformTag) =
        initValidationTransformTag(this)
        this.initFieldsStoreValidationTransformTag()

proc newStoreValidationTransformTag*(): StoreValidationTransformTag =
    result = jnewNamed(StoreValidationTransformTag(), "tags.StoreValidationTransformTag")
    initStoreValidationTransformTag(result)

method setStoreName*(this: StoreValidationTransformTag, value: string) =
        this.storeNameOfStoreValidationTransformTag = value
        this.getPropertiesHashMap().put(StoreFrontData.getInstance().NAME, this.storeNameOfStoreValidationTransformTag)

method doStartTag*(this: StoreValidationTransformTag): int32 {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                this.logUtilOfStoreValidationTransformTag.putF("Tag Start", this, this.tagStrings.DO_START_TAG)
            return procCall(ValidationTransformTag(this).doStartTag())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
            return ValidationTransformTag.SKIP_BODY

when declared(newStoreValidationTransformTagHook0):
    newStoreValidationTransformTagHook0 = proc (): ValidationTransformTag = newStoreValidationTransformTag()


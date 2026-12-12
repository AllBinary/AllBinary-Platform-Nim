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
# package tags.admin.storefront.statistics

{.warning[UnusedImport]: off.}
import allbinary_java
import tags/StoreValidationTransformTag as StoreValidationTransformTagModule
export StoreValidationTransformTagModule

type
    StoreFrontStatisticsTag* = ref object of StoreValidationTransformTag

proc newStoreFrontStatisticsTag*(): StoreFrontStatisticsTag
proc initStoreFrontStatisticsTag*(this: StoreFrontStatisticsTag)
method doStartTag*(this: StoreFrontStatisticsTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module


proc initStoreFrontStatisticsTag*(this: StoreFrontStatisticsTag) =
        initStoreValidationTransformTag(this)
        discard
        discard

proc newStoreFrontStatisticsTag*(): StoreFrontStatisticsTag =
    result = jnewNamed(StoreFrontStatisticsTag(), "tags.admin.storefront.statistics.StoreFrontStatisticsTag")
    initStoreFrontStatisticsTag(result)

method doStartTag*(this: StoreFrontStatisticsTag): int32 {.discardable.} =
        try:
            if (not jIsNil(this.getCommand())):
                if this.getCommand().compareTo(GLOBALS2.VIEW) == 0:
                    this.setName("Validation StoreFrontStatistics View")
                    this.setObjectFile("views.admin.storefront.statistics.ValidationStoreFrontStatisticsView")
                    discard
                else:
                    raise newJException("Exception", jstr("No Such View Command: ") & jstr(this.getCommand()))
                return procCall(StoreValidationTransformTag(this).doStartTag())
            raise newJException("Exception", "Command Null")
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e)
                return StoreValidationTransformTag.SKIP_BODY
            else:
                let e = jexception
                AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
                return StoreValidationTransformTag.SKIP_BODY

when declared(newStoreFrontStatisticsTagHook0):
    newStoreFrontStatisticsTagHook0 = proc (): StoreValidationTransformTag = newStoreFrontStatisticsTag()


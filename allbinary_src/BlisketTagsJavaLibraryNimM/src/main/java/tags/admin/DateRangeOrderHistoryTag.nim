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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/StoreValidationTransformTag as StoreValidationTransformTagModule
export StoreValidationTransformTagModule

type
    DateRangeOrderHistoryTag* = ref object of StoreValidationTransformTag
        logUtilOfDateRangeOrderHistoryTag*: LogUtil
        status*: string

proc newDateRangeOrderHistoryTag*(): DateRangeOrderHistoryTag
proc initDateRangeOrderHistoryTag*(this: DateRangeOrderHistoryTag)
method setStatus*(this: DateRangeOrderHistoryTag, value: string)
method doStartTag*(this: DateRangeOrderHistoryTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsDateRangeOrderHistoryTag(this: DateRangeOrderHistoryTag) =
    this.logUtilOfDateRangeOrderHistoryTag = LogUtil.getInstance()
    this.status = ""
    discard

proc initDateRangeOrderHistoryTag*(this: DateRangeOrderHistoryTag) =
        initStoreValidationTransformTag(this)
        this.initFieldsDateRangeOrderHistoryTag()

proc newDateRangeOrderHistoryTag*(): DateRangeOrderHistoryTag =
    result = jnewNamed(DateRangeOrderHistoryTag(), "tags.admin.DateRangeOrderHistoryTag")
    initDateRangeOrderHistoryTag(result)

method setStatus*(this: DateRangeOrderHistoryTag, value: string) =
        this.status = value

method doStartTag*(this: DateRangeOrderHistoryTag): int32 {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                this.logUtilOfDateRangeOrderHistoryTag.putF("Tag Start", this, this.tagStrings.DO_START_TAG)
            this.setName("Range Order History View")
            this.setObjectFile("views.admin.orderhistory.DateRangeOrderHistoryView")
            if (not jIsNil(this.getCommand())):
                if this.getCommand().compareTo(GLOBALS2.VIEW) == 0:
                    discard
                else:
                    raise newJException("Exception", jstr("No Such View Command: ") & jstr(this.getCommand()))
                return procCall(StoreValidationTransformTag(this).doStartTag())
            raise newJException("Exception", "Command Null")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
            return StoreValidationTransformTag.SKIP_BODY

when declared(newDateRangeOrderHistoryTagHook0):
    newDateRangeOrderHistoryTagHook0 = proc (): StoreValidationTransformTag = newDateRangeOrderHistoryTag()


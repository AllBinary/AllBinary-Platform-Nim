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
# package tags.generic.inventory

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/reflect/Method as MethodModule
export MethodModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/StoreValidationTransformTag as StoreValidationTransformTagModule
export StoreValidationTransformTagModule

type
    InventoryTag* = ref object of StoreValidationTransformTag
        logUtilOfInventoryTag*: LogUtil

proc newInventoryTag*(): InventoryTag
proc initInventoryTag*(this: InventoryTag)
method search*(this: InventoryTag)
method viewSummary*(this: InventoryTag)
method doStartTag*(this: InventoryTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import taghelpers/InventoryHelperFactory as InventoryHelperFactoryModule
export InventoryHelperFactoryModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsInventoryTag(this: InventoryTag) =
    this.logUtilOfInventoryTag = LogUtil.getInstance()
    discard

proc initInventoryTag*(this: InventoryTag) =
        initStoreValidationTransformTag(this)
        this.initFieldsInventoryTag()

proc newInventoryTag*(): InventoryTag =
    result = jnewNamed(InventoryTag(), "tags.generic.inventory.InventoryTag")
    initInventoryTag(result)

method search*(this: InventoryTag) =
        try:
            var anyType: JObject = newInventoryHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var `method`: Method = addressHelperClass.getMethod("search", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            this.pageContext.getOut().print(jresult)
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to search Inventory by keyword"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfInventoryTag.put(this.commonStrings.EXCEPTION, this, "search()", e)
                try:
                    this.pageContext.getOut().print(jstr(error) & jstr("<br>"))
                    this.pageContext.getOut().print(jstr(jstr("Exception: ") & jstr(e)) & jstr("<br>"))
                except CatchableError as jcaught:
                    let e2 = jToException(jcaught)
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LICENSINGERROR):
                        this.logUtilOfInventoryTag.put("Exception in Exception Handling", this, "search()", e)

method viewSummary*(this: InventoryTag) =
        try:
            var anyType: JObject = newInventoryHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var helperClass: string = jClassName(anyType)
            var `method`: Method = helperClass.getMethod("viewSummary", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            this.pageContext.getOut().print(jresult)
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to View Summary"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfInventoryTag.put(this.commonStrings.EXCEPTION, this, "viewSummary()", e)
                try:
                    this.pageContext.getOut().print(jstr(error) & jstr("<br>"))
                    this.pageContext.getOut().print(jstr(jstr("Exception: ") & jstr(e)) & jstr("<br>"))
                except CatchableError as jcaught:
                    let e2 = jToException(jcaught)
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LICENSINGERROR):
                        this.logUtilOfInventoryTag.put("Exception in Exception Handling", this, "viewSummary())", e)

method doStartTag*(this: InventoryTag): int32 {.discardable.} =
        try:
            if (not jIsNil(this.getCommand())):
                if this.getCommand().compareTo(GLOBALS2.SEARCH) == 0:
                    this.setName("Basic Search Inventory View")
                    this.setObjectFile("views.generic.inventory.AutoSearchValidationInventoryView")
                    this.search()
                    return StoreValidationTransformTag.EVAL_BODY_INCLUDE
                elif this.getCommand().compareTo(GLOBALS2.VIEWSUMMARY) == 0:
                    this.setName("Basic Inventory View")
                    this.setObjectFile("views.generic.inventory.AutoValidationInventoryView")
                    this.viewSummary()
                    return StoreValidationTransformTag.EVAL_BODY_INCLUDE
                elif this.getCommand().compareTo(GLOBALS2.VIEW) == 0:
                    this.setName("Basic Inventory View")
                    this.setObjectFile("views.generic.inventory.AutoValidationInventoryView")
                    return procCall(StoreValidationTransformTag(this).doStartTag())
                else:
                    raise newJException("Exception", jstr("No Such View Command: ") & jstr(this.getCommand()))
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

when declared(newInventoryTagHook0):
    newInventoryTagHook0 = proc (): StoreValidationTransformTag = newInventoryTag()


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
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/lang/reflect/Method as MethodModule
export MethodModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/CustomTagSupport as CustomTagSupportModule
export CustomTagSupportModule

type
    BasketTag* = ref object of CustomTagSupport
        logUtil*: LogUtil
        command*: string
        storeName*: string
        propertiesHashMap*: HashMap

proc newBasketTag*(): BasketTag
proc initBasketTag*(this: BasketTag)
method setCommand*(this: BasketTag, command: string)
method setStoreName*(this: BasketTag, value: string)
method isBasketEmpty*(this: BasketTag): bool {.discardable.}
method addItemToBasket*(this: BasketTag): bool {.discardable.}
method removeItemFromBasket*(this: BasketTag): bool {.discardable.}
method adjustBasket*(this: BasketTag): bool {.discardable.}
method doStartTag*(this: BasketTag): int32 {.discardable.}

import admin/taghelpers/BasketHelperFactory as BasketHelperFactoryModule
export BasketHelperFactoryModule
import admin/taghelpers/BasketRequestHelperFactory as BasketRequestHelperFactoryModule
export BasketRequestHelperFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/user/commerce/inventory/basket/BasketData as BasketDataModule
export BasketDataModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasketTag(this: BasketTag) =
    this.logUtil = LogUtil.getInstance()
    this.command = ""
    this.storeName = ""
    
    discard

proc initBasketTag*(this: BasketTag) =
        initCustomTagSupport(this)
        this.initFieldsBasketTag()
        discard

proc newBasketTag*(): BasketTag =
    result = jnewNamed(BasketTag(), "admin.tags.BasketTag")
    initBasketTag(result)

method setCommand*(this: BasketTag, command: string) =
        this.command = command

method setStoreName*(this: BasketTag, value: string) =
        this.storeName = value

method isBasketEmpty*(this: BasketTag): bool {.discardable.} =
        try:
            var anyType: JObject = newBasketHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var `method`: Method = jClassName(anyType).getMethod("isBasketEmpty", nil)
            var emptyBoolean: bool = jUnboxBoolean(`method`.invoke(anyType, nil))
            return emptyBoolean.booleanValue()
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "isBasketEmpty()", e)
                return true

method addItemToBasket*(this: BasketTag): bool {.discardable.} =
        try:
            var anyType: JObject = newBasketRequestHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var `method`: Method = jClassName(anyType).getMethod("addItemToBasket", nil)
            var emptyBoolean: bool = jUnboxBoolean(`method`.invoke(anyType, nil))
            return emptyBoolean.booleanValue()
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to add item from Basket"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "addItemToBasket()", e)
                return false

method removeItemFromBasket*(this: BasketTag): bool {.discardable.} =
        try:
            var anyType: JObject = newBasketRequestHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var `method`: Method = jClassName(anyType).getMethod("removeItemFromBasket", nil)
            var emptyBoolean: bool = jUnboxBoolean(`method`.invoke(anyType, nil))
            return emptyBoolean.booleanValue()
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to remove item from Basket"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "removeItemFromBasket()", e)
                return false

method adjustBasket*(this: BasketTag): bool {.discardable.} =
        try:
            var anyType: JObject = newBasketRequestHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var `method`: Method = jClassName(anyType).getMethod("adjustBasket", nil)
            var emptyBoolean: bool = jUnboxBoolean(`method`.invoke(anyType, nil))
            return emptyBoolean.booleanValue()
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to Adjust Basket"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "adjustBasket()", e)
                return false

method doStartTag*(this: BasketTag): int32 {.discardable.} =
        try:
            if (not jIsNil(this.command)):
                this.propertiesHashMap = StdUtil.getInstance().createHashMap()
                this.propertiesHashMap.put(StoreFrontData.getInstance().NAME, this.storeName)
                if jCompareTo(this.command, BasketData.INSERT) == 0:
                    if (not this.addItemToBasket()):
                        this.pageContext.getOut().println("Item is not currently being sold.<p/>")
                elif jCompareTo(this.command, BasketData.DELETE) == 0:
                    this.removeItemFromBasket()
                    discard
                elif jCompareTo(this.command, BasketData.ADJUST) == 0:
                    this.adjustBasket()
                    discard
                elif jCompareTo(this.command, BasketData.ISEMPTY) == 0:
                    if this.isBasketEmpty():
                        return this.EVAL_BODY_INCLUDE
                    else:
                        return CustomTagSupport.SKIP_BODY
            return CustomTagSupport.SKIP_BODY
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e)
                return CustomTagSupport.SKIP_BODY
            else:
                let e = jexception
                AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
                return CustomTagSupport.SKIP_BODY

when declared(newBasketTagHook0):
    newBasketTagHook0 = proc (): CustomTagSupport = newBasketTag()


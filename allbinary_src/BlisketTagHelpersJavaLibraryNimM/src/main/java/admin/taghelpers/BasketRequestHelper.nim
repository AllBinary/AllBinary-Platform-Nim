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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/TagHelper as TagHelperModule
export TagHelperModule

type
    BasketRequestHelper* = ref object of TagHelper
        logUtil*: LogUtil
        basicItemData*: BasicItemData
        weblisketSession*: WeblisketSession
        storeFrontInterface*: StoreFrontInterface
        propertiesHashMap*: HashMap
        pageContext*: PageContext
        request*: HttpServletRequest
        id*: string
        num*: string
        MAX*: int32

proc newBasketRequestHelper*(propertiesHashMap: HashMap, pageContext: PageContext): BasketRequestHelper
proc initBasketRequestHelper*(this: BasketRequestHelper, propertiesHashMap: HashMap, pageContext: PageContext)
method getFormData*(this: BasketRequestHelper) {.base.}
method addItemToBasket*(this: BasketRequestHelper): bool {.base, discardable.}
method removeItemFromBasket*(this: BasketRequestHelper): bool {.base, discardable.}
method adjustBasket*(this: BasketRequestHelper): bool {.base, discardable.}

import org/allbinary/business/context/modules/storefront/StoreFront as StoreFrontModule
export StoreFrontModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/user/commerce/inventory/basket/BasketData as BasketDataModule
export BasketDataModule
import org/allbinary/business/user/commerce/inventory/basket/BasketInterface as BasketInterfaceModule
export BasketInterfaceModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory as InventoryEntityFactoryModule
export InventoryEntityFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasketRequestHelper(this: BasketRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    
    
    
    
    
    this.id = ""
    this.num = ""
    this.MAX = 200
    discard

proc initBasketRequestHelper*(this: BasketRequestHelper, propertiesHashMap: HashMap, pageContext: PageContext) =
        initTagHelper(this)
        this.initFieldsBasketRequestHelper()
        this.propertiesHashMap = propertiesHashMap
        this.pageContext = pageContext
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        var storeName: string = jCastString(propertiesHashMap.get(StoreFrontData.getInstance().NAME))
        if (not jIsNil(storeName)):
            this.storeFrontInterface = StoreFrontFactory.getInstance(storeName)
            discard
        else:
            this.storeFrontInterface = newStoreFront()
        this.weblisketSession = newWeblisketSession(propertiesHashMap, pageContext)
        this.getFormData()

proc newBasketRequestHelper*(propertiesHashMap: HashMap, pageContext: PageContext): BasketRequestHelper =
    result = jnewNamed(BasketRequestHelper(), "admin.taghelpers.BasketRequestHelper")
    initBasketRequestHelper(result, propertiesHashMap, pageContext)

method getFormData*(this: BasketRequestHelper) {.base.} =
        this.id = this.request.getParameter(this.basicItemData.ID)
        this.num = this.request.getParameter(BasketData.ITEMTOTALINBASKET)

method addItemToBasket*(this: BasketRequestHelper): bool {.base, discardable.} =
        try:
            if (not jIsNil(this.id)) and (not jIsNil(this.num)):
                var basket: BasketInterface = this.weblisketSession.getOrder().getBasket()
                if (jIsNil(InventoryEntityFactory.getInstance().getInventoryEntityInstance().getItem(this.id))):
                    return false
                basket.addItem(this.id, this.num)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF("Successfully added item to Basket", this, "addItemToBasket()")
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "addItemToBasket()", e)
            return false

method removeItemFromBasket*(this: BasketRequestHelper): bool {.base, discardable.} =
        try:
            if (not jIsNil(this.id)):
                var basket: BasketInterface = this.weblisketSession.getOrder().getBasket()
                basket.removeItem(this.id)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF("Successfully removed item from Basket", this, "removeItemFromBasket()")
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "removeItemFromBasket()", e)
            return false

method adjustBasket*(this: BasketRequestHelper): bool {.base, discardable.} =
        try:
            var basket: BasketInterface = this.weblisketSession.getOrder().getBasket()
            if (not jIsNil(this.id)) and (not jIsNil(this.num)):
                basket.adjustItem(this.id, this.num)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF("Successfull Adjusted Basket", this, "adjustBasket()")
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "adjustBasket()", e)
            return false

when declared(newBasketRequestHelperHook2):
    newBasketRequestHelperHook2 = proc (propertiesHashMap: HashMap, pageContext: PageContext): TagHelper = newBasketRequestHelper(propertiesHashMap, pageContext)


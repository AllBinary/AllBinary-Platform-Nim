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
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/TagHelper as TagHelperModule
export TagHelperModule

type
    BasketHelper* = ref object of TagHelper
        logUtil*: LogUtil
        weblisketSession*: WeblisketSession
        storeFrontInterface*: StoreFrontInterface
        propertiesHashMap*: HashMap
        pageContext*: PageContext
        MAX*: int32

proc newBasketHelper*(hashMap: HashMap, pageContext: PageContext): BasketHelper
proc initBasketHelper*(this: BasketHelper, hashMap: HashMap, pageContext: PageContext)
method isBasketEmpty*(this: BasketHelper): bool {.base, discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/user/commerce/inventory/basket/BasketInterface as BasketInterfaceModule
export BasketInterfaceModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasketHelper(this: BasketHelper) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    
    this.MAX = 200
    discard

proc initBasketHelper*(this: BasketHelper, hashMap: HashMap, pageContext: PageContext) =
        initTagHelper(this)
        this.initFieldsBasketHelper()
        this.propertiesHashMap = hashMap
        this.pageContext = pageContext
        var storeName: string = jCastString(this.propertiesHashMap.get(StoreFrontData.getInstance().NAME))
        if (not jIsNil(storeName)):
            this.storeFrontInterface = StoreFrontFactory.getInstance(storeName)
        this.weblisketSession = newWeblisketSession(hashMap, pageContext)

proc newBasketHelper*(hashMap: HashMap, pageContext: PageContext): BasketHelper =
    result = jnewNamed(BasketHelper(), "admin.taghelpers.BasketHelper")
    initBasketHelper(result, hashMap, pageContext)

method isBasketEmpty*(this: BasketHelper): bool {.base, discardable.} =
        try:
            var basket: BasketInterface = this.weblisketSession.getOrder().getBasket()
            if basket.getNumberOfItems().intValue() <= 0:
                return true
            else:
                return false
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isBasketEmpty()", e)
            return true

when declared(newBasketHelperHook2):
    newBasketHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): TagHelper = newBasketHelper(hashMap, pageContext)


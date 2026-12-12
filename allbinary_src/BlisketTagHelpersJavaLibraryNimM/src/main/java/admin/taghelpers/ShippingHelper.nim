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
    ShippingHelper* = ref object of TagHelper
        logUtil*: LogUtil
        weblisketSession*: WeblisketSession
        storeFrontInterface*: StoreFrontInterface
        propertiesHashMap*: HashMap
        pageContext*: PageContext
        request*: HttpServletRequest
        shippingType*: string

proc newShippingHelper*(hashMap: HashMap, pageContext: PageContext): ShippingHelper
proc initShippingHelper*(this: ShippingHelper, hashMap: HashMap, pageContext: PageContext)
method getFormData*(this: ShippingHelper) {.base.}
method setShippingType*(this: ShippingHelper): string {.base, discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/user/commerce/inventory/order/OrderInterface as OrderInterfaceModule
export OrderInterfaceModule
import org/allbinary/business/user/commerce/shipping/ShippingMethodData as ShippingMethodDataModule
export ShippingMethodDataModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsShippingHelper(this: ShippingHelper) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    
    
    this.shippingType = ""
    discard

proc initShippingHelper*(this: ShippingHelper, hashMap: HashMap, pageContext: PageContext) =
        initTagHelper(this)
        this.initFieldsShippingHelper()
        this.pageContext = pageContext
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        var storeName: string = jCastString(hashMap.get(StoreFrontData.getInstance().NAME))
        if (not jIsNil(storeName)):
            this.storeFrontInterface = StoreFrontFactory.getInstance(storeName)
        this.weblisketSession = newWeblisketSession(hashMap, pageContext)
        this.getFormData()

proc newShippingHelper*(hashMap: HashMap, pageContext: PageContext): ShippingHelper =
    result = jnewNamed(ShippingHelper(), "admin.taghelpers.ShippingHelper")
    initShippingHelper(result, hashMap, pageContext)

method getFormData*(this: ShippingHelper) {.base.} =
        this.shippingType = this.request.getParameter(ShippingMethodData.NAME)

method setShippingType*(this: ShippingHelper): string {.base, discardable.} =
        try:
            var success: string = "Successfully Set Shipping Type"
            var order: OrderInterface = this.weblisketSession.getOrder()
            order.setShippingMethod(this.shippingType)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "setShippingType()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to view Shipping Type"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setShippingType()", e)
            return error

when declared(newShippingHelperHook2):
    newShippingHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): TagHelper = newShippingHelper(hashMap, pageContext)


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
# package views.admin.inventory.listings

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/control/search/SearchRequest as SearchRequestModule
export SearchRequestModule
import views/admin/inventory/listings/ProductListingInterface as ProductListingInterfaceModule
export ProductListingInterfaceModule

type
    ProductListingFactory* = ref object of JObject

proc newProductListingFactory*(): ProductListingFactory
proc initProductListingFactory*(this: ProductListingFactory)
proc getInstance*(t: typedesc[ProductListingFactory], searchRequest: SearchRequest): ProductListingInterface {.discardable.}

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import views/admin/inventory/listings/ProductListing as ProductListingModule
export ProductListingModule


proc initProductListingFactory*(this: ProductListingFactory) =
        discard
        discard

proc newProductListingFactory*(): ProductListingFactory =
    result = jnewNamed(ProductListingFactory(), "views.admin.inventory.listings.ProductListingFactory")
    initProductListingFactory(result)

proc getInstance*(t: typedesc[ProductListingFactory], searchRequest: SearchRequest): ProductListingInterface {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            return ProductListingInterface(JObject(newProductListing(searchRequest)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                logUtil.put(commonStrings.EXCEPTION, "ProductListingFactory", commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckProductListingFactory() {.used.} =
        discard ProductListingFactory.getInstance(default(SearchRequest))



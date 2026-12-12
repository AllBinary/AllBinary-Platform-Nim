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
import views/admin/inventory/listings/InventoryViewSearchInterface as InventoryViewSearchInterfaceModule
export InventoryViewSearchInterfaceModule

type
    InventoryViewFactory* = ref object of JObject

proc newInventoryViewFactory*(): InventoryViewFactory
proc initInventoryViewFactory*(this: InventoryViewFactory)
proc getInstance*(t: typedesc[InventoryViewFactory], searchRequest: SearchRequest): InventoryViewSearchInterface {.discardable.}

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import views/generic/inventory/InventorySearch as InventorySearchModule
export InventorySearchModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


proc initInventoryViewFactory*(this: InventoryViewFactory) =
        discard
        discard

proc newInventoryViewFactory*(): InventoryViewFactory =
    result = jnewNamed(InventoryViewFactory(), "views.admin.inventory.listings.InventoryViewFactory")
    initInventoryViewFactory(result)

proc getInstance*(t: typedesc[InventoryViewFactory], searchRequest: SearchRequest): InventoryViewSearchInterface {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            return newInventorySearch(searchRequest)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                logUtil.put(commonStrings.EXCEPTION, "InventoryViewFactory", "getInstance(SearchRequest)", e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckInventoryViewFactory() {.used.} =
        discard InventoryViewFactory.getInstance(default(SearchRequest))



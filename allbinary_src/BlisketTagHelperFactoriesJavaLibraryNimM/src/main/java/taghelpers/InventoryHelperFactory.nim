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
# package taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    InventoryHelperFactory* = ref object of JObject
        logUtil*: LogUtil

proc newInventoryHelperFactory*(): InventoryHelperFactory
proc initInventoryHelperFactory*(this: InventoryHelperFactory)
method getInstance*(this: InventoryHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.base, discardable.}

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import taghelpers/InventoryHelper as InventoryHelperModule
export InventoryHelperModule


# Java field initializers run after the base initializer
proc initFieldsInventoryHelperFactory(this: InventoryHelperFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initInventoryHelperFactory*(this: InventoryHelperFactory) =
        this.initFieldsInventoryHelperFactory()
        discard

proc newInventoryHelperFactory*(): InventoryHelperFactory =
    result = jnewNamed(InventoryHelperFactory(), "taghelpers.InventoryHelperFactory")
    initInventoryHelperFactory(result)

method getInstance*(this: InventoryHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.base, discardable.} =
        try:
            return newInventoryHelper(hashMap, pageContext)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil


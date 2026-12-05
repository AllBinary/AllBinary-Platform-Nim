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
# package org.allbinary.business.user.commerce.money.tax.modules

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Float as FloatModule
export FloatModule
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule

type
    TaxModuleInterface* = ref object of JObject

proc newTaxModuleInterface*(): TaxModuleInterface = TaxModuleInterface()



method getTaxRate*(this: TaxModuleInterface, streetAddress: StreetAddress, storeFrontInterface: StoreFrontInterface): float32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTaxRate")

method isValid*(this: TaxModuleInterface, streetAddress: StreetAddress, storeFrontInterface: StoreFrontInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isValid")


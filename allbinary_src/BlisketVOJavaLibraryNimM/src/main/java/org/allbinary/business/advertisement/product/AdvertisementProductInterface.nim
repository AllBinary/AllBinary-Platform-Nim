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
# package org.allbinary.business.advertisement.product

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/control/contraints/size/TwoDimensionalConstraintInterface as TwoDimensionalConstraintInterfaceModule
export TwoDimensionalConstraintInterfaceModule

type
    AdvertisementProductInterface* = ref object of JObject

proc newAdvertisementProductInterface*(): AdvertisementProductInterface = AdvertisementProductInterface()



method getType*(this: AdvertisementProductInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getType")

method getLink*(this: AdvertisementProductInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLink")

method getNumber*(this: AdvertisementProductInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getNumber")

method getTwoDimensionalConstraint*(this: AdvertisementProductInterface): TwoDimensionalConstraintInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTwoDimensionalConstraint")


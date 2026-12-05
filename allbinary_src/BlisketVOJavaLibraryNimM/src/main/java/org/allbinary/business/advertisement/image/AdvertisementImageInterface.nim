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
# package org.allbinary.business.advertisement.image

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/control/contraints/size/TwoDimensionalConstraintInterface as TwoDimensionalConstraintInterfaceModule
export TwoDimensionalConstraintInterfaceModule

type
    AdvertisementImageInterface* = ref object of JObject

proc newAdvertisementImageInterface*(): AdvertisementImageInterface = AdvertisementImageInterface()



method getFileName*(this: AdvertisementImageInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFileName")

method getUrl*(this: AdvertisementImageInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUrl")

method getTwoDimensionalConstraint*(this: AdvertisementImageInterface): TwoDimensionalConstraintInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTwoDimensionalConstraint")


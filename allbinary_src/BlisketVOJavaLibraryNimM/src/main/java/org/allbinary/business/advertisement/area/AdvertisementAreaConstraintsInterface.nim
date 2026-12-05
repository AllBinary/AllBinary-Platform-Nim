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
# package org.allbinary.business.advertisement.area

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/control/contraints/display/browser/DisplayInBrowserContraintsInterface as DisplayInBrowserContraintsInterfaceModule
export DisplayInBrowserContraintsInterfaceModule
import org/allbinary/logic/control/contraints/size/TwoDimensionalConstraintInterface as TwoDimensionalConstraintInterfaceModule
export TwoDimensionalConstraintInterfaceModule

type
    AdvertisementAreaConstraintsInterface* = ref object of JObject

proc newAdvertisementAreaConstraintsInterface*(): AdvertisementAreaConstraintsInterface = AdvertisementAreaConstraintsInterface()



method getDisplayInBrowserContraints*(this: AdvertisementAreaConstraintsInterface): DisplayInBrowserContraintsInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDisplayInBrowserContraints")

method getTwoDimensionContraints*(this: AdvertisementAreaConstraintsInterface): TwoDimensionalConstraintInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTwoDimensionContraints")


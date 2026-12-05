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
# package org.allbinary.business.user.commerce.shipping

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/shipping/modules/ShippingInterface as ShippingInterfaceModule
export ShippingInterfaceModule

type
    ShippingMethodsInterface* = ref object of JObject

proc newShippingMethodsInterface*(): ShippingMethodsInterface = ShippingMethodsInterface()



method get*(this: ShippingMethodsInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "get")

method getShippingInterface*(this: ShippingMethodsInterface, name: string): ShippingInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getShippingInterface")

method getDefault*(this: ShippingMethodsInterface): ShippingInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDefault")


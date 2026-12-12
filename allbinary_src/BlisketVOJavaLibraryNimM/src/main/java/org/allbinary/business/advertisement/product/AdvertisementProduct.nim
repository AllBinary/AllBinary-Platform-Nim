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
import org/allbinary/business/advertisement/product/AdvertisementProductInterface as AdvertisementProductInterfaceModule
export AdvertisementProductInterfaceModule

type
    AdvertisementProduct* = ref object of AdvertisementProductInterface
        `type`*: string
        link*: string
        number*: int32
        constraint*: TwoDimensionalConstraintInterface

proc newAdvertisementProduct*(): AdvertisementProduct
proc initAdvertisementProduct*(this: AdvertisementProduct)
method getType*(this: AdvertisementProduct): string {.discardable.}
method getLink*(this: AdvertisementProduct): string {.discardable.}
method getNumber*(this: AdvertisementProduct): int32 {.discardable.}
method getTwoDimensionalConstraint*(this: AdvertisementProduct): TwoDimensionalConstraintInterface {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsAdvertisementProduct(this: AdvertisementProduct) =
    this.`type` = ""
    this.link = ""
    this.number = 0
    
    discard

proc initAdvertisementProduct*(this: AdvertisementProduct) =
        this.initFieldsAdvertisementProduct()
        discard

proc newAdvertisementProduct*(): AdvertisementProduct =
    result = jnewNamed(AdvertisementProduct(), "org.allbinary.business.advertisement.product.AdvertisementProduct")
    initAdvertisementProduct(result)

method getType*(this: AdvertisementProduct): string {.discardable.} =
        return this.`type`

method getLink*(this: AdvertisementProduct): string {.discardable.} =
        return this.link

method getNumber*(this: AdvertisementProduct): int32 {.discardable.} =
        return this.number

method getTwoDimensionalConstraint*(this: AdvertisementProduct): TwoDimensionalConstraintInterface {.discardable.} =
        return this.constraint


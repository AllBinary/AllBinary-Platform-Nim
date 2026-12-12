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
import org/allbinary/business/advertisement/image/AdvertisementImageInterface as AdvertisementImageInterfaceModule
export AdvertisementImageInterfaceModule

type
    AdvertisementImage* = ref object of AdvertisementImageInterface
        imageFileName*: string
        imageUrl*: string
        constraint*: TwoDimensionalConstraintInterface

proc newAdvertisementImage*(): AdvertisementImage
proc initAdvertisementImage*(this: AdvertisementImage)
method getFileName*(this: AdvertisementImage): string {.discardable.}
method getUrl*(this: AdvertisementImage): string {.discardable.}
method getTwoDimensionalConstraint*(this: AdvertisementImage): TwoDimensionalConstraintInterface {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsAdvertisementImage(this: AdvertisementImage) =
    this.imageFileName = ""
    this.imageUrl = ""
    
    discard

proc initAdvertisementImage*(this: AdvertisementImage) =
        this.initFieldsAdvertisementImage()
        discard

proc newAdvertisementImage*(): AdvertisementImage =
    result = jnewNamed(AdvertisementImage(), "org.allbinary.business.advertisement.image.AdvertisementImage")
    initAdvertisementImage(result)

method getFileName*(this: AdvertisementImage): string {.discardable.} =
        return this.imageFileName

method getUrl*(this: AdvertisementImage): string {.discardable.} =
        return this.imageUrl

method getTwoDimensionalConstraint*(this: AdvertisementImage): TwoDimensionalConstraintInterface {.discardable.} =
        return this.constraint


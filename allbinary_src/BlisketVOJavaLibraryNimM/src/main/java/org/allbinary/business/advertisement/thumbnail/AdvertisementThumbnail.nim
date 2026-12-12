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
# package org.allbinary.business.advertisement.thumbnail

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/control/contraints/size/TwoDimensionalConstraintInterface as TwoDimensionalConstraintInterfaceModule
export TwoDimensionalConstraintInterfaceModule
import org/allbinary/business/advertisement/thumbnail/AdvertisementThumbnailInterface as AdvertisementThumbnailInterfaceModule
export AdvertisementThumbnailInterfaceModule

type
    AdvertisementThumbnail* = ref object of AdvertisementThumbnailInterface
        imageFileName*: string
        imageUrl*: string
        constraint*: TwoDimensionalConstraintInterface

proc newAdvertisementThumbnail*(): AdvertisementThumbnail
proc initAdvertisementThumbnail*(this: AdvertisementThumbnail)
method getFileName*(this: AdvertisementThumbnail): string {.discardable.}
method getUrl*(this: AdvertisementThumbnail): string {.discardable.}
method getTwoDimensionalConstraint*(this: AdvertisementThumbnail): TwoDimensionalConstraintInterface {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsAdvertisementThumbnail(this: AdvertisementThumbnail) =
    this.imageFileName = ""
    this.imageUrl = ""
    
    discard

proc initAdvertisementThumbnail*(this: AdvertisementThumbnail) =
        this.initFieldsAdvertisementThumbnail()
        discard

proc newAdvertisementThumbnail*(): AdvertisementThumbnail =
    result = jnewNamed(AdvertisementThumbnail(), "org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnail")
    initAdvertisementThumbnail(result)

method getFileName*(this: AdvertisementThumbnail): string {.discardable.} =
        return this.imageFileName

method getUrl*(this: AdvertisementThumbnail): string {.discardable.} =
        return this.imageUrl

method getTwoDimensionalConstraint*(this: AdvertisementThumbnail): TwoDimensionalConstraintInterface {.discardable.} =
        return this.constraint


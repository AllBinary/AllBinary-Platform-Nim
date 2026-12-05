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
# package org.allbinary.business.advertisement

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/advertisement/image/AdvertisementImageInterface as AdvertisementImageInterfaceModule
export AdvertisementImageInterfaceModule
import org/allbinary/business/advertisement/product/AdvertisementProductInterface as AdvertisementProductInterfaceModule
export AdvertisementProductInterfaceModule
import org/allbinary/business/advertisement/thumbnail/AdvertisementThumbnailInterface as AdvertisementThumbnailInterfaceModule
export AdvertisementThumbnailInterfaceModule
import org/allbinary/business/user/commerce/money/Money as MoneyModule
export MoneyModule
import org/allbinary/logic/control/contraints/display/browser/DisplayInBrowserContraintsInterface as DisplayInBrowserContraintsInterfaceModule
export DisplayInBrowserContraintsInterfaceModule

type
    AdvertisementInterface* = ref object of JObject

proc newAdvertisementInterface*(): AdvertisementInterface = AdvertisementInterface()



method getArtist*(this: AdvertisementInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getArtist")

method getArtistLink*(this: AdvertisementInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getArtistLink")

method getTitle*(this: AdvertisementInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTitle")

method getDateAdded*(this: AdvertisementInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDateAdded")

method getDirectory*(this: AdvertisementInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDirectory")

method getFramedLink*(this: AdvertisementInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFramedLink")

method getListPrice*(this: AdvertisementInterface): Money {.base, discardable.} =
        raise newJException("AbstractMethodError", "getListPrice")

method getOurPrice*(this: AdvertisementInterface): Money {.base, discardable.} =
        raise newJException("AbstractMethodError", "getOurPrice")

method getRank*(this: AdvertisementInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getRank")

method getImage*(this: AdvertisementInterface): AdvertisementImageInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getImage")

method getProduct*(this: AdvertisementInterface): AdvertisementProductInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getProduct")

method getThumbnail*(this: AdvertisementInterface): AdvertisementThumbnailInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getThumbnail")

method getDisplayInBrowserContraintsInterface*(this: AdvertisementInterface): DisplayInBrowserContraintsInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDisplayInBrowserContraintsInterface")

method setArtist*(this: AdvertisementInterface, artist: string) {.base.} =
        raise newJException("AbstractMethodError", "setArtist")

method setArtistLink*(this: AdvertisementInterface, artistLink: string) {.base.} =
        raise newJException("AbstractMethodError", "setArtistLink")

method setTitle*(this: AdvertisementInterface, title: string) {.base.} =
        raise newJException("AbstractMethodError", "setTitle")

method setDateAdded*(this: AdvertisementInterface, dateAdded: string) {.base.} =
        raise newJException("AbstractMethodError", "setDateAdded")

method setDirectory*(this: AdvertisementInterface, directory: string) {.base.} =
        raise newJException("AbstractMethodError", "setDirectory")

method setFramedLink*(this: AdvertisementInterface, framedLink: string) {.base.} =
        raise newJException("AbstractMethodError", "setFramedLink")

method setRank*(this: AdvertisementInterface, rank: int32) {.base.} =
        raise newJException("AbstractMethodError", "setRank")

method setImage*(this: AdvertisementInterface, AdvertisementImageInterface: AdvertisementImageInterface) {.base.} =
        raise newJException("AbstractMethodError", "setImage")

method setProduct*(this: AdvertisementInterface, AdvertisementProductInterface: AdvertisementProductInterface) {.base.} =
        raise newJException("AbstractMethodError", "setProduct")

method setThumbnail*(this: AdvertisementInterface, AdvertisementThumbnailInterface: AdvertisementThumbnailInterface) {.base.} =
        raise newJException("AbstractMethodError", "setThumbnail")


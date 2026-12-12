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
import org/allbinary/business/advertisement/AdvertisementInterface as AdvertisementInterfaceModule
export AdvertisementInterfaceModule

type
    Advertisement* = ref object of AdvertisementInterface
        artist*: string
        artistLink*: string
        title*: string
        dateAdded*: string
        directory*: string
        framedLink*: string
        rank*: int32
        listPrice*: Money
        ourPrice*: Money
        image*: AdvertisementImageInterface
        product*: AdvertisementProductInterface
        thumbnail*: AdvertisementThumbnailInterface
        displayInBrowserContraintsInterface*: DisplayInBrowserContraintsInterface

proc newAdvertisement*(): Advertisement
proc initAdvertisement*(this: Advertisement)
method getArtist*(this: Advertisement): string {.discardable.}
method setArtist*(this: Advertisement, artist: string)
method getArtistLink*(this: Advertisement): string {.discardable.}
method setArtistLink*(this: Advertisement, artistLink: string)
method getTitle*(this: Advertisement): string {.discardable.}
method setTitle*(this: Advertisement, title: string)
method getDateAdded*(this: Advertisement): string {.discardable.}
method setDateAdded*(this: Advertisement, dateAdded: string)
method getDirectory*(this: Advertisement): string {.discardable.}
method setDirectory*(this: Advertisement, directory: string)
method getFramedLink*(this: Advertisement): string {.discardable.}
method setFramedLink*(this: Advertisement, framedLink: string)
method getListPrice*(this: Advertisement): Money {.discardable.}
method setListPrice*(this: Advertisement, listPrice: Money) {.base.}
method getOurPrice*(this: Advertisement): Money {.discardable.}
method setOurPrice*(this: Advertisement, ourPrice: Money) {.base.}
method getRank*(this: Advertisement): int32 {.discardable.}
method setRank*(this: Advertisement, rank: int32)
method getImage*(this: Advertisement): AdvertisementImageInterface {.discardable.}
method setImage*(this: Advertisement, image: AdvertisementImageInterface)
method getProduct*(this: Advertisement): AdvertisementProductInterface {.discardable.}
method setProduct*(this: Advertisement, product: AdvertisementProductInterface)
method getThumbnail*(this: Advertisement): AdvertisementThumbnailInterface {.discardable.}
method setThumbnail*(this: Advertisement, thumbnail: AdvertisementThumbnailInterface)
method getDisplayInBrowserContraintsInterface*(this: Advertisement): DisplayInBrowserContraintsInterface {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsAdvertisement(this: Advertisement) =
    this.artist = ""
    this.artistLink = ""
    this.title = ""
    this.dateAdded = ""
    this.directory = ""
    this.framedLink = ""
    this.rank = 0
    
    
    
    
    
    
    discard

proc initAdvertisement*(this: Advertisement) =
        this.initFieldsAdvertisement()
        this.displayInBrowserContraintsInterface = nil

proc newAdvertisement*(): Advertisement =
    result = jnewNamed(Advertisement(), "org.allbinary.business.advertisement.Advertisement")
    initAdvertisement(result)

method getArtist*(this: Advertisement): string {.discardable.} =
        return this.artist

method setArtist*(this: Advertisement, artist: string) =
        this.artist = artist

method getArtistLink*(this: Advertisement): string {.discardable.} =
        return this.artistLink

method setArtistLink*(this: Advertisement, artistLink: string) =
        this.artistLink = artistLink

method getTitle*(this: Advertisement): string {.discardable.} =
        return this.title

method setTitle*(this: Advertisement, title: string) =
        this.title = title

method getDateAdded*(this: Advertisement): string {.discardable.} =
        return this.dateAdded

method setDateAdded*(this: Advertisement, dateAdded: string) =
        this.dateAdded = dateAdded

method getDirectory*(this: Advertisement): string {.discardable.} =
        return this.directory

method setDirectory*(this: Advertisement, directory: string) =
        this.directory = directory

method getFramedLink*(this: Advertisement): string {.discardable.} =
        return this.framedLink

method setFramedLink*(this: Advertisement, framedLink: string) =
        this.framedLink = framedLink

method getListPrice*(this: Advertisement): Money {.discardable.} =
        return this.listPrice

method setListPrice*(this: Advertisement, listPrice: Money) {.base.} =
        this.listPrice = listPrice

method getOurPrice*(this: Advertisement): Money {.discardable.} =
        return this.ourPrice

method setOurPrice*(this: Advertisement, ourPrice: Money) {.base.} =
        this.ourPrice = ourPrice

method getRank*(this: Advertisement): int32 {.discardable.} =
        return this.rank

method setRank*(this: Advertisement, rank: int32) =
        this.rank = rank

method getImage*(this: Advertisement): AdvertisementImageInterface {.discardable.} =
        return this.image

method setImage*(this: Advertisement, image: AdvertisementImageInterface) =
        this.image = image

method getProduct*(this: Advertisement): AdvertisementProductInterface {.discardable.} =
        return this.product

method setProduct*(this: Advertisement, product: AdvertisementProductInterface) =
        this.product = product

method getThumbnail*(this: Advertisement): AdvertisementThumbnailInterface {.discardable.} =
        return this.thumbnail

method setThumbnail*(this: Advertisement, thumbnail: AdvertisementThumbnailInterface) =
        this.thumbnail = thumbnail

method getDisplayInBrowserContraintsInterface*(this: Advertisement): DisplayInBrowserContraintsInterface {.discardable.} =
        return this.displayInBrowserContraintsInterface


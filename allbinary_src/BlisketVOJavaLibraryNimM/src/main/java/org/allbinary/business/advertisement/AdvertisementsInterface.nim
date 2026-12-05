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
import org/allbinary/business/advertisement/AdvertisementInterface as AdvertisementInterfaceModule
export AdvertisementInterfaceModule

type
    AdvertisementsInterface* = ref object of JObject

proc newAdvertisementsInterface*(): AdvertisementsInterface = AdvertisementsInterface()



method add*(this: AdvertisementsInterface, advertisementInterface: AdvertisementInterface) {.base.} =
        raise newJException("AbstractMethodError", "add")

method get*(this: AdvertisementsInterface, index: int32): AdvertisementInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "get")

method getCurrentPageNum*(this: AdvertisementsInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCurrentPageNum")

method getErrorDescription*(this: AdvertisementsInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getErrorDescription")

method getErrorNum*(this: AdvertisementsInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getErrorNum")

method getNumberOfPosters*(this: AdvertisementsInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getNumberOfPosters")

method getNumberOfProductsInPage*(this: AdvertisementsInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getNumberOfProductsInPage")

method getStatusCode*(this: AdvertisementsInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStatusCode")

method getTotalNumberOfProducts*(this: AdvertisementsInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTotalNumberOfProducts")

method isSearchValid*(this: AdvertisementsInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isSearchValid")

method setCurrentPageNum*(this: AdvertisementsInterface, currentPageNum: int32) {.base.} =
        raise newJException("AbstractMethodError", "setCurrentPageNum")

method setErrorDescription*(this: AdvertisementsInterface, errorDescription: string) {.base.} =
        raise newJException("AbstractMethodError", "setErrorDescription")

method setErrorNum*(this: AdvertisementsInterface, errorNum: string) {.base.} =
        raise newJException("AbstractMethodError", "setErrorNum")

method setNumberOfProductsInPage*(this: AdvertisementsInterface, numberOfProductsInPage: int32) {.base.} =
        raise newJException("AbstractMethodError", "setNumberOfProductsInPage")

method setStatusCode*(this: AdvertisementsInterface, statusCode: int32) {.base.} =
        raise newJException("AbstractMethodError", "setStatusCode")

method setTotalNumberOfProducts*(this: AdvertisementsInterface, totalNumberOfProducts: int32) {.base.} =
        raise newJException("AbstractMethodError", "setTotalNumberOfProducts")

method toString*(this: AdvertisementsInterface): string {.discardable.} =
        raise newJException("AbstractMethodError", "toString")


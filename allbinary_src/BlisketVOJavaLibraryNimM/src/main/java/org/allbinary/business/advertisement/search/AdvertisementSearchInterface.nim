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
# package org.allbinary.business.advertisement.search

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/advertisement/search/category/AdvertisementCategoryInterface as AdvertisementCategoryInterfaceModule
export AdvertisementCategoryInterfaceModule
import org/allbinary/business/advertisement/search/website/AdvertisementWebsiteInterface as AdvertisementWebsiteInterfaceModule
export AdvertisementWebsiteInterfaceModule
import org/allbinary/logic/control/contraints/price/PriceConstraintInterface as PriceConstraintInterfaceModule
export PriceConstraintInterfaceModule
import org/allbinary/logic/control/contraints/size/TwoDimensionalConstraintInterface as TwoDimensionalConstraintInterfaceModule
export TwoDimensionalConstraintInterfaceModule

type
    AdvertisementSearchInterface* = ref object of JObject

proc newAdvertisementSearchInterface*(): AdvertisementSearchInterface = AdvertisementSearchInterface()



method getWebSite*(this: AdvertisementSearchInterface): AdvertisementWebsiteInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getWebSite")

method getCategory*(this: AdvertisementSearchInterface): AdvertisementCategoryInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCategory")

method getSizeConstraints*(this: AdvertisementSearchInterface): TwoDimensionalConstraintInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSizeConstraints")

method getPricingConstraints*(this: AdvertisementSearchInterface): PriceConstraintInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPricingConstraints")

method getPageNumber*(this: AdvertisementSearchInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPageNumber")

method getProductsPerPage*(this: AdvertisementSearchInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getProductsPerPage")

method getSearchParams*(this: AdvertisementSearchInterface): HashMap {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSearchParams")

method setCategory*(this: AdvertisementSearchInterface, advertisementCategoryInterface: AdvertisementCategoryInterface) {.base.} =
        raise newJException("AbstractMethodError", "setCategory")

method setSizeConstraints*(this: AdvertisementSearchInterface, twoDimensionConstraintsInterface: TwoDimensionalConstraintInterface) {.base.} =
        raise newJException("AbstractMethodError", "setSizeConstraints")

method setPricingConstraints*(this: AdvertisementSearchInterface, priceConstraintInterface: PriceConstraintInterface) {.base.} =
        raise newJException("AbstractMethodError", "setPricingConstraints")

method setPageNumber*(this: AdvertisementSearchInterface, pageNumber: int32) {.base.} =
        raise newJException("AbstractMethodError", "setPageNumber")

method setProductsPerPage*(this: AdvertisementSearchInterface, productsPerPage: int32) {.base.} =
        raise newJException("AbstractMethodError", "setProductsPerPage")

method setSearchParams*(this: AdvertisementSearchInterface, columnAndKeywordHashMap: HashMap) {.base.} =
        raise newJException("AbstractMethodError", "setSearchParams")


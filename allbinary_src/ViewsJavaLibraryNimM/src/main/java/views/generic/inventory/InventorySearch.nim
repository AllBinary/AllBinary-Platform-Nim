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
# package views.generic.inventory

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/search/SearchRequest as SearchRequestModule
export SearchRequestModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import views/admin/inventory/listings/InventoryViewSearchInterface as InventoryViewSearchInterfaceModule
export InventoryViewSearchInterfaceModule

type
    InventorySearch* = ref object of InventoryViewSearchInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        basicItemData*: BasicItemData
        searchRequest*: SearchRequest

proc newInventorySearch*(searchRequest: SearchRequest): InventorySearch
proc initInventorySearch*(this: InventorySearch, searchRequest: SearchRequest)
method searchSingleStaticPage*(this: InventorySearch): string {.discardable.}
method searchSingleDynamicPage*(this: InventorySearch): string {.discardable.}
method search*(this: InventorySearch): JArray[string] {.discardable.}
method getProduct*(this: InventorySearch, product: string): string {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/data/tables/staticpages/StaticPagesEntity as StaticPagesEntityModule
export StaticPagesEntityModule
import org/allbinary/logic/control/search/SearchParams as SearchParamsModule
export SearchParamsModule
import org/allbinary/logic/io/InputOutputTypeData as InputOutputTypeDataModule
export InputOutputTypeDataModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/string/regex/replace/Replace as ReplaceModule
export ReplaceModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import views/generic/inventory/InventorySearchUtil as InventorySearchUtilModule
export InventorySearchUtilModule
import views/generic/inventory/InventorySearchProductUtil as InventorySearchProductUtilModule
export InventorySearchProductUtilModule


# Java field initializers run after the base initializer
proc initFieldsInventorySearch(this: InventorySearch) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    
    discard

proc initInventorySearch*(this: InventorySearch, searchRequest: SearchRequest) =
        discard
        this.initFieldsInventorySearch()
        this.searchRequest = searchRequest

proc newInventorySearch*(searchRequest: SearchRequest): InventorySearch =
    result = jnewNamed(InventorySearch(), "views.generic.inventory.InventorySearch")
    initInventorySearch(result, searchRequest)

method searchSingleStaticPage*(this: InventorySearch): string {.discardable.} =
        try:
            var storeFront: StoreFrontInterface = this.searchRequest.getStoreFront()
            var searchParams: SearchParams = this.searchRequest.getParams()
            var columnValueHashMap: HashMap = searchParams.get()
            var file: string = newStaticPagesEntity().getFile(storeFront.getName(), newReplace("-", CommonSeps.getInstance().SPACE).all(jCastString(columnValueHashMap.get(this.basicItemData.KEYWORDS))))
            if StringValidationUtil.getInstance().isEmpty(file):
                return ""
            else:
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append(storeFront.getCurrentHostName())
                stringBuffer.append(storeFront.getCurrentHostNamePath())
                stringBuffer.append(storeFront.getStaticPath())
                stringBuffer.append(file)
                stringBuffer.append(this.searchRequest.getParams().getEndPage())
                stringBuffer.append(AbPathData.getInstance().EXTENSION_SEP)
                stringBuffer.append(InputOutputTypeData.getInstance().DEFAULT)
                var filePath: string = newReplace(CommonSeps.getInstance().SPACE, "%20").all(stringBuffer.toString())
                return filePath
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING):
                this.logUtil.put(this.commonStrings.FAILURE, this, "searchSingleStaticPage", e)
            raise newJException("Exception", "Failed retrieve Single Product Page Static")

method searchSingleDynamicPage*(this: InventorySearch): string {.discardable.} =
        try:
            var str: JArray[string] = this.search()
            return str[this.searchRequest.getParams().getStartPageInt().intValue()]
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGINGERROR):
                this.logUtil.put(this.commonStrings.FAILURE, this, "searchSingleDynamicPage", e)
            raise newJException("Exception", "Failed retrieve Single Product Page Dynamically")

method search*(this: InventorySearch): JArray[string] {.discardable.} =
        let abeClientInformation: AbeClientInformationInterface = ServiceClientInformationInterfaceFactory.getInstance()
        let inventorySearchUtil: InventorySearchUtil = InventorySearchUtil.getInstance()
        let vector: BasicArrayList = inventorySearchUtil.getBasicItemIdColumn(this.searchRequest)
        return inventorySearchUtil.search(abeClientInformation, this.searchRequest, vector)

method getProduct*(this: InventorySearch, product: string): string {.discardable.} =
        let abeClientInformation: AbeClientInformationInterface = ServiceClientInformationInterfaceFactory.getInstance()
        return InventorySearchProductUtil.getInstance().getProduct(abeClientInformation, this.searchRequest, product)


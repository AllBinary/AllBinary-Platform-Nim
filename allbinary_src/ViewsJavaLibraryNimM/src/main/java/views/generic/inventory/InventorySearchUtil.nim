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
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/search/SearchRequest as SearchRequestModule
export SearchRequestModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/data/TransformDocumentInterface as TransformDocumentInterfaceModule
export TransformDocumentInterfaceModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    InventorySearchUtil* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        commonPhoneStrings*: CommonPhoneStrings
        basicItemData*: BasicItemData

proc newInventorySearchUtil*(): InventorySearchUtil
proc getInstance*(t: typedesc[InventorySearchUtil]): InventorySearchUtil {.discardable.}
method getBasicItemIdColumn*(this: InventorySearchUtil, searchRequest: SearchRequest): BasicArrayList {.base, discardable.}
method getNoResults*(this: InventorySearchUtil, viewDocumentInterface: TransformDocumentInterface, inventoryNode: Node): string {.base, discardable.}
method search*(this: InventorySearchUtil, abeClientInformation: AbeClientInformationInterface, searchRequest: SearchRequest, column: BasicArrayList): JArray[string] {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/inventory/InventoryData as InventoryDataModule
export InventoryDataModule
import org/allbinary/business/user/commerce/inventory/basket/BasketData as BasketDataModule
export BasketDataModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemView as BasicItemViewModule
export BasicItemViewModule
import org/allbinary/business/user/commerce/inventory/item/ItemInterface as ItemInterfaceModule
export ItemInterfaceModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntity as InventoryEntityModule
export InventoryEntityModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory as InventoryEntityFactoryModule
export InventoryEntityFactoryModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/control/search/SearchData as SearchDataModule
export SearchDataModule
import org/allbinary/logic/control/search/SearchParams as SearchParamsModule
export SearchParamsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/string/regex/replace/Replace as ReplaceModule
export ReplaceModule
import org/allbinary/logic/visual/transform/StoreTransformer as StoreTransformerModule
export StoreTransformerModule
import org/allbinary/logic/visual/transform/data/TransformStoreDocumentFactory as TransformStoreDocumentFactoryModule
export TransformStoreDocumentFactoryModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpSearch as TransformInfoHttpSearchModule
export TransformInfoHttpSearchModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import views/generic/inventory/InventoryColumnUtil as InventoryColumnUtilModule
export InventoryColumnUtilModule

var InventorySearchUtil_instanceValue: InventorySearchUtil
var InventorySearchUtil_instanceSet = false
var InventorySearchUtil_instanceFailed = false
proc instance*(t: typedesc[InventorySearchUtil]): InventorySearchUtil =
    if not InventorySearchUtil_instanceSet:
        InventorySearchUtil_instanceSet = true
        try:
            InventorySearchUtil_instanceValue = newInventorySearchUtil()
        except JException:
            InventorySearchUtil_instanceFailed = true
            raise
    elif InventorySearchUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InventorySearchUtil")
    InventorySearchUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsInventorySearchUtil(this: InventorySearchUtil) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.commonPhoneStrings = CommonPhoneStrings.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    discard

proc initInventorySearchUtil*(this: InventorySearchUtil) =
    this.initFieldsInventorySearchUtil()

proc newInventorySearchUtil*(): InventorySearchUtil =
    result = jnewNamed(InventorySearchUtil(), "views.generic.inventory.InventorySearchUtil")
    initInventorySearchUtil(result)

proc getInstance*(t: typedesc[InventorySearchUtil]): InventorySearchUtil {.discardable.} =
        return InventorySearchUtil.instance

method getBasicItemIdColumn*(this: InventorySearchUtil, searchRequest: SearchRequest): BasicArrayList {.base, discardable.} =
        var inventoryEntityInterface: InventoryEntity = InventoryEntityFactory.getInstance().getInventoryEntityInstance()
        var storeFrontInterface: StoreFrontInterface = searchRequest.getStoreFront()
        var inventorySearchUtil: InventoryColumnUtil = InventoryColumnUtil.getInstance()
        var column: BasicArrayList = inventorySearchUtil.getColumnWhereLike(inventoryEntityInterface, storeFrontInterface.getCategoryPath(), this.basicItemData.ID)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING):
            this.logUtil.putF(jstr("Number Of Items Found: ") & jstr(column.size()), this, "search")
        var subStoreVector: BasicArrayList = storeFrontInterface.getSubStores()
        var size: int32 = subStoreVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var subStore: string = jCastString(subStoreVector.get(index))
                var substoreIdColumn: BasicArrayList = inventorySearchUtil.getColumnWhereLike(inventoryEntityInterface, subStore, this.basicItemData.ID)
                column.addAllList(substoreIdColumn)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING):
            this.logUtil.putF(jstr("Number Of Items Found Including SubStores: ") & jstr(column.size()), this, "search")
        return column

method getNoResults*(this: InventorySearchUtil, viewDocumentInterface: TransformDocumentInterface, inventoryNode: Node): string {.base, discardable.} =
        inventoryNode.appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData.TOTAL_NUMBER_PAGES, this.commonPhoneStrings.ZERO))
        inventoryNode.appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData.TOTAL_NUMBER_ITEMS, this.commonPhoneStrings.ZERO))
        var success: string = XmlDocumentHelper.toString(viewDocumentInterface.getDoc())
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING):
            this.logUtil.putF(jstr("No Results Xml: ") & jstr(success), this, "search")
        return success

method search*(this: InventorySearchUtil, abeClientInformation: AbeClientInformationInterface, searchRequest: SearchRequest, column: BasicArrayList): JArray[string] {.base, discardable.} =
        try:
            var inventoryEntityInterface: InventoryEntity = InventoryEntityFactory.getInstance().getInventoryEntityInstance()
            var searchParams: SearchParams = searchRequest.getParams()
            var startPage: int32 = searchParams.getStartPageInt().intValue()
            var endPage: int32 = searchParams.getEndPageInt().intValue()
            var pageLength: int32 = searchParams.getLengthInt().intValue()
            var savedPagesInRange: int32 = 0
            var columnValueHashMap: HashMap = searchParams.get()
            var keyword: string = newReplace("-", CommonSeps.getInstance().SPACE).all(jCastString(columnValueHashMap.get(this.basicItemData.KEYWORDS)))
            if StringValidationUtil.getInstance().isEmpty(keyword):
                return nil
            var stringBuffer: StringMaker = newStringMaker()
            if startPage >= 0:
                if pageLength == 0:
                    pageLength = SearchData.DEFAULT_PAGE_LENGTH
                let MAXPAGES: int32 = 100
                let productListingPages: JArray[string] = newJArray[system.string](MAXPAGES, "")
                let documents: JArray[Document] = newJArray[Document](MAXPAGES, default(Document))
                let inventoryNodes: JArray[Node] = newJArray[Node](MAXPAGES, default(Node))
                keyword = jToUpperCase(keyword)
                var lastPage: int32 = -1
                var numberOfResultsOnCurrentPage: int32 = 0
                var numberOfResults: int32 = 0
                var viewDocumentInterface: TransformDocumentInterface = TransformStoreDocumentFactory.getInstance(searchRequest)
                var inventoryNode: Node = viewDocumentInterface.getDoc().createElement(InventoryData.INVENTORY)
                viewDocumentInterface.getBaseNode().appendChild(inventoryNode)
                inventoryNode.appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData.PAGE, startPage.toString()))
                if (not jIsNil(searchRequest.getFileBaseName())):
                    inventoryNode.appendChild(searchRequest.getFileBaseNameNode(viewDocumentInterface.getDoc()))
                var currentPage: int32 = -1
                let size: int32 = column.size()
                block:
                    var index: int32 = 0
                    while index < size:
                        defer: index = index +% 1
                        var product: string = jNewString(jCastString(column.get(index)))
                        var itemInterface: ItemInterface = inventoryEntityInterface.getItem(product)
                        var keywords: string = itemInterface.getKeywords()
                        keywords = jToUpperCase(keywords)
                        if jIndexOf(keywords, keyword) != -1:
                            if currentPage +% 1 >= startPage and currentPage +% 1 <= endPage:
                                var itemNode: Node = newBasicItemView(itemInterface, newBasicArrayListD()).toXmlNode(viewDocumentInterface.getDoc())
                                itemNode.appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface.getDoc(), BasketData.ITEMTOTALINBASKET, this.commonPhoneStrings.ONE))
                                inventoryNode.appendChild(itemNode.cloneNode(true))
                            currentPage = ((numberOfResults +% 1) div pageLength) -% 1
                            numberOfResultsOnCurrentPage = numberOfResultsOnCurrentPage +% 1
                            if lastPage < currentPage:
                                if currentPage >= startPage and currentPage <= endPage:
                                    inventoryNode.appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, numberOfResultsOnCurrentPage.toString()))
                                    documents[currentPage] = viewDocumentInterface.getDoc()
                                    inventoryNodes[currentPage] = inventoryNode
                                    savedPagesInRange = savedPagesInRange +% 1
                                    viewDocumentInterface = TransformStoreDocumentFactory.getInstance(searchRequest)
                                    inventoryNode = viewDocumentInterface.getDoc().createElement(InventoryData.INVENTORY)
                                    viewDocumentInterface.getBaseNode().appendChild(inventoryNode)
                                    inventoryNode.appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData.PAGE, currentPage +% 1.toString()))
                                    if (not jIsNil(searchRequest.getFileBaseName())):
                                        inventoryNode.appendChild(searchRequest.getFileBaseNameNode(viewDocumentInterface.getDoc()))
                                lastPage = currentPage
                                numberOfResultsOnCurrentPage = 0
                            numberOfResults = numberOfResults +% 1
                            if lastPage >= MAXPAGES -% 1:
                                break
                if numberOfResultsOnCurrentPage > 0 and (currentPage +% 1 >= startPage and currentPage +% 1 <= endPage):
                    inventoryNode.appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, numberOfResultsOnCurrentPage -% 1.toString()))
                    documents[lastPage +% 1] = viewDocumentInterface.getDoc()
                    inventoryNodes[lastPage +% 1] = inventoryNode
                    savedPagesInRange = savedPagesInRange +% 1
                if numberOfResultsOnCurrentPage > 0:
                    lastPage = lastPage +% 1
                if endPage > MAXPAGES -% 1:
                    endPage = MAXPAGES -% 1
                block:
                    var index: int32 = startPage
                    while index <= endPage:
                        defer: index = index +% 1
                        if index <= lastPage:
                            var tempDocument: Document = documents[index]
                            inventoryNodes[index].appendChild(ModDomHelper.createNameValueNodes(tempDocument, SearchData.TOTAL_NUMBER_PAGES, lastPage +% 1.toString()))
                            inventoryNodes[index].appendChild(ModDomHelper.createNameValueNodes(tempDocument, SearchData.TOTAL_NUMBER_ITEMS, numberOfResults.toString()))
                            block:
                                var pageIndex: int32 = 0
                                while pageIndex <= lastPage:
                                    defer: pageIndex = pageIndex +% 1
                                    stringBuffer.delete(0, stringBuffer.length())
                                    stringBuffer.append(searchRequest.getFileBaseName())
                                    if stringBuffer.length() > 0:
                                        if pageIndex != 0:
                                            stringBuffer.append(jstr(pageIndex))
                                        inventoryNodes[index].appendChild(ModDomHelper.createNameValueNodes(tempDocument, SearchData.PAGE_INFO, jstr(pageIndex), stringBuffer.toString()))
                                        discard
                                    else:
                                        inventoryNodes[index].appendChild(ModDomHelper.createNameValueNodes(tempDocument, SearchData.PAGE_INFO, jstr(pageIndex), SearchData.SEARCH))
                            var success: string = XmlDocumentHelper.toString(tempDocument)
                            productListingPages[index] = newStoreTransformer(abeClientInformation, TransformInfoInterface(JObject(newTransformInfoHttpSearch(searchRequest)))).translate(success)
                if savedPagesInRange == 0:
                    var jresult: string = this.getNoResults(viewDocumentInterface, inventoryNode)
                    productListingPages[0] = newStoreTransformer(abeClientInformation, newTransformInfoHttpSearch(searchRequest)).translate(jresult)
                return productListingPages
            else:
                return nil
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGINGERROR):
                this.logUtil.put(this.commonStrings.FAILURE, this, "search", e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckInventorySearchUtil() {.used.} =
        discard InventorySearchUtil.getInstance()
        discard InventorySearchUtil.instance


when defined(jClinits):
    proc jclinitInventorySearchUtil*() =
        discard InventorySearchUtil.instance



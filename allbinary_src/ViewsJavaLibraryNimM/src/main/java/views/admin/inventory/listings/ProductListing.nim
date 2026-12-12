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
# package views.admin.inventory.listings

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/HashSet as HashSetModule
export HashSetModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntity as StoreFrontsEntityModule
export StoreFrontsEntityModule
import org/allbinary/data/tables/staticpages/StaticPagesEntity as StaticPagesEntityModule
export StaticPagesEntityModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntity as InventoryEntityModule
export InventoryEntityModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/search/SearchRequest as SearchRequestModule
export SearchRequestModule
import org/allbinary/logic/io/file/directory/Directory as DirectoryModule
export DirectoryModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import views/admin/inventory/listings/ProductListingInterface as ProductListingInterfaceModule
export ProductListingInterfaceModule

type
    ProductListing* = ref object of ProductListingInterface
        logUtil*: LogUtil
        directory*: Directory
        basicItemData*: BasicItemData
        storeFronts*: StoreFrontsEntity
        staticPages*: StaticPagesEntity
        inventory*: InventoryEntity
        searchRequest*: SearchRequest
        INVENTORY*: string

proc newProductListing*(searchRequest: SearchRequest): ProductListing
proc initProductListing*(this: ProductListing, searchRequest: SearchRequest)
method getHashSet*(this: ProductListing, storeFront: StoreFrontInterface): HashSet {.base, discardable.}
method savePage*(this: ProductListing, file: string, data: string) {.base.}
method create*(this: ProductListing, keywordData: string, keywordFilenameHashMap: HashMap, vector: BasicArrayList, staticPath: AbPath) {.base.}
method addStaticPageInfoToDatabase*(this: ProductListing, storeFront: StoreFrontInterface, keywordFilenameHashMap: HashMap) {.base.}
method generateAll*(this: ProductListing): string {.discardable.}
method generateAll*(this: ProductListing, storeName: string): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/control/search/SearchParams as SearchParamsModule
export SearchParamsModule
import org/allbinary/logic/io/AbDataOutputStream as AbDataOutputStreamModule
export AbDataOutputStreamModule
import org/allbinary/logic/io/DataOutputStreamFactory as DataOutputStreamFactoryModule
export DataOutputStreamFactoryModule
import org/allbinary/logic/io/InputOutputTypeData as InputOutputTypeDataModule
export InputOutputTypeDataModule
import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/SpecialCharacterUtil as SpecialCharacterUtilModule
export SpecialCharacterUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/regex/replace/Replace as ReplaceModule
export ReplaceModule
import org/allbinary/logic/string/tokens/UniqueTokens as UniqueTokensModule
export UniqueTokensModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import views/generic/inventory/InventoryColumnUtil as InventoryColumnUtilModule
export InventoryColumnUtilModule
import views/generic/inventory/InventorySearchUtil as InventorySearchUtilModule
export InventorySearchUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsProductListing(this: ProductListing) =
    this.logUtil = LogUtil.getInstance()
    this.directory = Directory.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    
    
    
    
    this.INVENTORY = ".InventoryView"
    discard

proc initProductListing*(this: ProductListing, searchRequest: SearchRequest) =
        this.initFieldsProductListing()
        this.searchRequest = searchRequest
        this.storeFronts = newStoreFrontsEntity()
        this.staticPages = newStaticPagesEntity()
        this.inventory = newInventoryEntity()

proc newProductListing*(searchRequest: SearchRequest): ProductListing =
    result = jnewNamed(ProductListing(), "views.admin.inventory.listings.ProductListing")
    initProductListing(result, searchRequest)

method getHashSet*(this: ProductListing, storeFront: StoreFrontInterface): HashSet {.base, discardable.} =
        var inventoryColumnUtil: InventoryColumnUtil = InventoryColumnUtil.getInstance()
        var keywords: BasicArrayList = inventoryColumnUtil.getColumnWhereLike(this.inventory, storeFront.getCategoryPath(), this.basicItemData.KEYWORDS)
        var subStoreVector: BasicArrayList = storeFront.getSubStores()
        var size: int32 = subStoreVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var subStore: string = jCastString(subStoreVector.get(index))
                var substoreKeywords: BasicArrayList = inventoryColumnUtil.getColumnWhereLike(this.inventory, jstr(AbPathData.getInstance().SEPARATOR) & jstr(subStore), this.basicItemData.CATEGORY)
                keywords.addAllList(substoreKeywords)
        var uniqueTokens: UniqueTokens = newUniqueTokens()
        var keywordHashSet: HashSet = uniqueTokens.getWhithoutDashesAndSkipNumberOnlyTokens(keywords)
        return keywordHashSet

method savePage*(this: ProductListing, file: string, data: string) {.base.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().STATICPAGEGENERATIONLOGGING):
            this.logUtil.putF(jstr("Creating File: ") & jstr(file), this, "generateAll()")
        var newFile: AbFile = AbFile.createAbFile(file)
        if newFile.exists():
            newFile.delete()
        newFile.createNewFile()
        if newFile.exists():
            var idOutData: AbDataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(newFile)
            idOutData.writeBytes(data)
            idOutData.flush()
            StreamUtil.getInstance().close(idOutData)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().STATICPAGEGENERATIONLOGGING):
                this.logUtil.putF(jstr("Wrote Total Bytes: ") & jstr(newFile.length()), this, "generateAll()")
        else:
            raise newJException("Exception", jstr("Could Not Create: ") & jstr(file))

method create*(this: ProductListing, keywordData: string, keywordFilenameHashMap: HashMap, vector: BasicArrayList, staticPath: AbPath) {.base.} =
        var stringBuffer: StringMaker = newStringMaker()
        var hashMap: HashMap = SpecialCharacterUtil.getHashMap()
        hashMap.put(CommonSeps.getInstance().SPACE, StringUtil.getInstance().EMPTY_STRING)
        var pageName: string = newReplace(hashMap).all(keywordData)
        var searchParams: SearchParams = this.searchRequest.getParams()
        searchParams.add(this.basicItemData.KEYWORDS, keywordData)
        searchParams.setStartPage(CommonPhoneStrings.getInstance().ZERO)
        this.searchRequest.setParams(searchParams)
        this.searchRequest.setFileBaseName(pageName)
        let abeClientInformation: AbeClientInformationInterface = ServiceClientInformationInterfaceFactory.getInstance()
        let inventorySearchUtil: InventorySearchUtil = InventorySearchUtil.getInstance()
        var productListingPages: JArray[string] = inventorySearchUtil.search(abeClientInformation, this.searchRequest, vector)
        block:
            var index: int32 = 0
            while index < productListingPages.length:
                defer: index = index +% 1
                if (jIsNil(productListingPages[index])):
                    break
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().STATICPAGEGENERATIONLOGGING):
                    this.logUtil.putF(jstr("Saving Listing: ") & jstr(index), this, "generateAll()")
                var indexStr: string = StringUtil.getInstance().EMPTY_STRING
                if index > 0:
                    indexStr = index.toString()
                keywordFilenameHashMap.put(keywordData, jstr(pageName) & jstr(indexStr))
                stringBuffer.delete(0, stringBuffer.length())
                stringBuffer.append(staticPath.toString())
                stringBuffer.append(pageName)
                stringBuffer.append(indexStr)
                stringBuffer.append(AbPathData.getInstance().EXTENSION_SEP)
                stringBuffer.append(InputOutputTypeData.getInstance().DEFAULT)
                var file: string = stringBuffer.toString()
                if (not this.directory.create(staticPath)):
                    raise newJException("Exception", jstr("Could Not Create Directory: ") & jstr(staticPath))
                this.savePage(file, productListingPages[index])

method addStaticPageInfoToDatabase*(this: ProductListing, storeFront: StoreFrontInterface, keywordFilenameHashMap: HashMap) {.base.} =
        var keywordHashSet: Set = keywordFilenameHashMap.keySet()
        let keywordArray: JArray[JObject] = keywordHashSet.toArray()
        let size: int32 = keywordArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var insertVector: BasicArrayList = newBasicArrayListD()
                var keywordData: string = jCastString(keywordArray[index])
                var fileName: string = jCastString(keywordFilenameHashMap.get(keywordData))
                insertVector.add(storeFront.getName())
                insertVector.add(keywordData)
                insertVector.add(fileName)
                this.staticPages.insert(insertVector)

method generateAll*(this: ProductListing): string {.discardable.} =
        try:
            let storeFront: StoreFrontInterface = this.searchRequest.getStoreFront()
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(URLGLOBALS.getWebappPath())
            stringBuffer.append(storeFront.getName())
            stringBuffer.append(AbPathData.getInstance().SEPARATOR)
            stringBuffer.append(storeFront.getStaticPath())
            let staticPath: AbPath = newAbPath(stringBuffer.toString(), StringUtil.getInstance().EMPTY_STRING)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().STATICPAGEGENERATIONLOGGING):
                this.logUtil.putF(jstr("Store Static Pages Path: ") & jstr(staticPath), this, "generateAll()")
            let keywordHashSet: HashSet = this.getHashSet(storeFront)
            let keywordArray: JArray[JObject] = keywordHashSet.toArray()
            let size: int32 = keywordArray.length
            var keywordFilenameHashMap: HashMap = StdUtil.getInstance().createHashMap()
            if size == 0:
                stringBuffer.delete(0, stringBuffer.length())
                stringBuffer.append("Products For ")
                stringBuffer.append(storeFront.getName())
                stringBuffer.append(" Store Not Found")
                return stringBuffer.toString()
            let inventorySearchUtil: InventorySearchUtil = InventorySearchUtil.getInstance()
            let vector: BasicArrayList = inventorySearchUtil.getBasicItemIdColumn(this.searchRequest)
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var keywordData: string = jCastString(keywordArray[index])
                    if jLength(keywordData) > 1:
                        this.create(keywordData, keywordFilenameHashMap, vector, staticPath)
            this.addStaticPageInfoToDatabase(storeFront, keywordFilenameHashMap)
            stringBuffer.delete(0, stringBuffer.length())
            stringBuffer.append("Static Files Generated Successfully For ")
            stringBuffer.append(storeFront.getName())
            stringBuffer.append(" it used packages ")
            stringBuffer.append(storeFront.getPackageLocation())
            stringBuffer.append(this.INVENTORY)
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

method generateAll*(this: ProductListing, storeName: string): string {.discardable.} =
        var storeName = storeName
        try:
            var stringBuffer: StringMaker = newStringMaker()
            if (not jIsNil(storeName)):
                if jCompareTo(storeName, GLOBALS2.GENERATEALLSTORES) != 0:
                    this.searchRequest.setStoreFront(this.storeFronts.getStoreFrontInterface(storeName))
                    stringBuffer.append(this.generateAll())
                    stringBuffer.append("<br />")
                    discard
                else:
                    var storeFrontVector: BasicArrayList = this.storeFronts.getStoreFrontNames()
                    let size: int32 = storeFrontVector.size()
                    block:
                        var index: int32 = 0
                        while index < size:
                            defer: index = index +% 1
                            storeName = jCastString(storeFrontVector.get(index))
                            this.searchRequest.setStoreFront(this.storeFronts.getStoreFrontInterface(storeName))
                            stringBuffer.append(this.generateAll())
                            stringBuffer.append("<br />")
            else:
                return "Generation Failed No Store Specified<br/>"
            stringBuffer.append("All Static Pages Generated<br/>")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e


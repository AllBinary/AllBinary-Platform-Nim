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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Map as MapModule
export MapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/business/category/CategoryInterface as CategoryInterfaceModule
export CategoryInterfaceModule
import org/allbinary/data/tree/category/CategoryLoaderInterface as CategoryLoaderInterfaceModule
export CategoryLoaderInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import admin/taghelpers/ModifyTable as ModifyTableModule
export ModifyTableModule

type
    CategoryRequestHelper* = ref object of ModifyTable
        logUtil*: LogUtil
        pageContext*: PageContext
        hashMap*: HashMap
        request*: HttpServletRequest
        categoryLoaderInterface*: CategoryLoaderInterface
        categoryInterface*: CategoryInterface
        childCategoryInterface*: CategoryInterface
        transformInfoInterface*: TransformInfoInterface

proc newCategoryRequestHelper*(hashMap: HashMap, pageContext: PageContext): CategoryRequestHelper
proc initCategoryRequestHelper*(this: CategoryRequestHelper, hashMap: HashMap, pageContext: PageContext)
method getXmlData*(this: CategoryRequestHelper) {.base.}
method setCategoryLoader*(this: CategoryRequestHelper, requestNode: Node) {.base.}
method insert*(this: CategoryRequestHelper): string {.discardable.}
method delete*(this: CategoryRequestHelper): string {.discardable.}
method viewCategory*(this: CategoryRequestHelper): string {.base, discardable.}
method viewCategories*(this: CategoryRequestHelper): string {.base, discardable.}
method update*(this: CategoryRequestHelper): string {.discardable.}

import org/allbinary/business/category/CategoryComponent as CategoryComponentModule
export CategoryComponentModule
import org/allbinary/business/category/CategoryData as CategoryDataModule
export CategoryDataModule
import org/allbinary/business/category/store/StoreCategoryFactory as StoreCategoryFactoryModule
export StoreCategoryFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/data/tree/category/CategoryLoaderFactory as CategoryLoaderFactoryModule
export CategoryLoaderFactoryModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoBasic as TransformInfoBasicModule
export TransformInfoBasicModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var CategoryRequestHelper_categoryRequestValue: string
var CategoryRequestHelper_categoryRequestSet = false
var CategoryRequestHelper_categoryRequestFailed = false
proc categoryRequest*(t: typedesc[CategoryRequestHelper]): string =
    if not CategoryRequestHelper_categoryRequestSet:
        CategoryRequestHelper_categoryRequestSet = true
        try:
            CategoryRequestHelper_categoryRequestValue = newStringMaker().append("<").append(CategoryData.getInstance().REQUEST).append(">").toString()
        except JException:
            CategoryRequestHelper_categoryRequestFailed = true
            raise
    elif CategoryRequestHelper_categoryRequestFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CategoryRequestHelper")
    CategoryRequestHelper_categoryRequestValue


# Java field initializers run after the base initializer
proc initFieldsCategoryRequestHelper(this: CategoryRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    
    
    
    
    discard

proc initCategoryRequestHelper*(this: CategoryRequestHelper, hashMap: HashMap, pageContext: PageContext) =
        initModifyTable(this)
        this.initFieldsCategoryRequestHelper()
        try:
            this.request = HttpServletRequest(JObject(pageContext.getRequest()))
            this.pageContext = pageContext
            this.hashMap = hashMap
            this.getXmlData()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "CategoryRequestHelper()", e)

proc newCategoryRequestHelper*(hashMap: HashMap, pageContext: PageContext): CategoryRequestHelper =
    result = jnewNamed(CategoryRequestHelper(), "admin.taghelpers.CategoryRequestHelper")
    initCategoryRequestHelper(result, hashMap, pageContext)

method getXmlData*(this: CategoryRequestHelper) {.base.} =
        try:
            var map: Map = this.request.getParameterMap()
            let categoryData: CategoryData = CategoryData.getInstance()
            let keys: Set = map.keySet()
            let keyArray: JArray[JObject] = keys.toArray()
            let size: int32 = keyArray.length
            if size > 0:
                var xmlRequest: string = jCastString(keyArray[0])
                var index: int32 = 1
                while index < size and (not jStartsWith(xmlRequest, CategoryRequestHelper.categoryRequest)):
                    xmlRequest = jCastString(keyArray[index])
                    if jStartsWith(xmlRequest, CategoryRequestHelper.categoryRequest):
                        break
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                    this.logUtil.putF(xmlRequest, this, "getXmlData()")
                var document: Document = DomDocumentHelper.create(xmlRequest)
                var requestNode: Node = DomSearchHelper.getNode(categoryData.REQUEST, document.getChildNodes())
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                    this.logUtil.putF(XmlDocumentHelper.toString(document), this, "getXmlData()")
                this.setCategoryLoader(requestNode)
                var parentCategoryNode: Node = DomSearchHelper.getNode(categoryData.PARENT, requestNode.getChildNodes())
                var categoryNode: Node = DomSearchHelper.getNode(categoryData.NAME, parentCategoryNode.getChildNodes())
                this.categoryInterface = CategoryInterface(JObject(newStoreCategoryFactory(this.transformInfoInterface).getRootInstanceFromNode(categoryNode)))
                this.categoryInterface = this.categoryLoaderInterface.get(this.categoryInterface)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                    this.categoryInterface.log()
                    this.logUtil.putF("Loaded Parent Category", this, "getXmlData()")
                var childCategoryNode: Node = DomSearchHelper.getNodeNoThrow(categoryData.NAME, requestNode.getChildNodes())
                if (not jIsNil(childCategoryNode)):
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                        this.logUtil.putF("Loading Child Category", this, "getXmlData()")
                    this.childCategoryInterface = CategoryInterface(JObject(newStoreCategoryFactory(this.transformInfoInterface).getInstance(childCategoryNode)))
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                        this.childCategoryInterface.log()
                        this.logUtil.putF("Loaded Child Category", this, "getXmlData()")
                else:
                    this.childCategoryInterface = this.categoryInterface
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getXmlData()", e)

method setCategoryLoader*(this: CategoryRequestHelper, requestNode: Node) {.base.} =
        var storeNameNode: Node = DomSearchHelper.getNode(StoreFrontData.getInstance().NAME, requestNode.getChildNodes())
        if (not jIsNil(storeNameNode)):
            var storeName: string = DomNodeHelper.getTextNodeValue(storeNameNode)
            if (not jIsNil(storeName)):
                var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(storeName)
                this.transformInfoInterface = TransformInfoInterface(JObject(newTransformInfoBasic(storeFrontInterface, this.hashMap, this.pageContext)))
                if (jIsNil(this.transformInfoInterface)):
                    raise newJException("Exception", "TransformInfo null")
                var storeCategoryFactory: StoreCategoryFactory = newStoreCategoryFactory(this.transformInfoInterface)
                this.categoryLoaderInterface = CategoryLoaderFactory.getInstance(storeCategoryFactory)
                discard
            else:
                raise newJException("Exception", jstr("Store Name Error: ") & jstr(storeName))

method insert*(this: CategoryRequestHelper): string {.discardable.} =
        try:
            var success: string = "Successfully Added the following to the Category table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF("inserting", this, "insert()")
            this.categoryLoaderInterface.insert(this.categoryInterface, this.childCategoryInterface)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "insert()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to add item to Category"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "insert()", e)
            return error

method delete*(this: CategoryRequestHelper): string {.discardable.} =
        try:
            var success: string = jstr(jstr(jstr("Successfully Removed ") & jstr(CategoryData.getInstance().NAME)) & jstr("=")) & jstr(this.childCategoryInterface.getPath())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF("Deleting", this, "delete()")
            this.categoryLoaderInterface.delete(this.categoryInterface, this.childCategoryInterface)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "delete()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            try:
                var error: string = jstr("Failed to remove category: ") & jstr(this.childCategoryInterface.getPath())
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e)
                return error
            except CatchableError as jcaught:
                let e2 = jToException(jcaught)
                var error: string = "Failed to remove category and show the path of the failed category"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e2)
                return error

method viewCategory*(this: CategoryRequestHelper): string {.base, discardable.} =
        try:
            var document: Document = newCategoryComponent(this.childCategoryInterface).toXmlDoc()
            var xmlString: string = XmlDocumentHelper.toString(document)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(xmlString, this, "viewCategory()")
            return xmlString
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to get Category"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "viewCategory()", e)
            return error

method viewCategories*(this: CategoryRequestHelper): string {.base, discardable.} =
        try:
            var success: string = StringUtil.getInstance().EMPTY_STRING
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "viewCategories()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to view Categories table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "viewCategories()", e)
            return error

method update*(this: CategoryRequestHelper): string {.discardable.} =
        try:
            var success: string = "New Item Successfully added"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to add Item"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

when defined(jStaticCheck):
    proc jStaticCheckCategoryRequestHelper() {.used.} =
        discard CategoryRequestHelper.categoryRequest


when defined(jClinits):
    proc jclinitCategoryRequestHelper*() =
        discard CategoryRequestHelper.categoryRequest


when declared(newCategoryRequestHelperHook2):
    newCategoryRequestHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): ModifyTable = newCategoryRequestHelper(hashMap, pageContext)


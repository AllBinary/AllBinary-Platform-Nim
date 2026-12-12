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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/search/SearchRequest as SearchRequestModule
export SearchRequestModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    InventorySearchProductUtil* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        ITEM_NOT_FOUND*: string

proc newInventorySearchProductUtil*(): InventorySearchProductUtil
proc getInstance*(t: typedesc[InventorySearchProductUtil]): InventorySearchProductUtil {.discardable.}
method getProduct*(this: InventorySearchProductUtil, abeClientInformation: AbeClientInformationInterface, searchRequest: SearchRequest, product: string): string {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemView as BasicItemViewModule
export BasicItemViewModule
import org/allbinary/business/user/commerce/inventory/item/ItemInterface as ItemInterfaceModule
export ItemInterfaceModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntity as InventoryEntityModule
export InventoryEntityModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory as InventoryEntityFactoryModule
export InventoryEntityFactoryModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/visual/transform/StoreTransformer as StoreTransformerModule
export StoreTransformerModule
import org/allbinary/logic/visual/transform/data/TransformDocumentInterface as TransformDocumentInterfaceModule
export TransformDocumentInterfaceModule
import org/allbinary/logic/visual/transform/data/TransformStoreDocumentFactory as TransformStoreDocumentFactoryModule
export TransformStoreDocumentFactoryModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpSearch as TransformInfoHttpSearchModule
export TransformInfoHttpSearchModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var InventorySearchProductUtil_instanceValue: InventorySearchProductUtil
var InventorySearchProductUtil_instanceSet = false
var InventorySearchProductUtil_instanceFailed = false
proc instance*(t: typedesc[InventorySearchProductUtil]): InventorySearchProductUtil =
    if not InventorySearchProductUtil_instanceSet:
        InventorySearchProductUtil_instanceSet = true
        try:
            InventorySearchProductUtil_instanceValue = newInventorySearchProductUtil()
        except JException:
            InventorySearchProductUtil_instanceFailed = true
            raise
    elif InventorySearchProductUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InventorySearchProductUtil")
    InventorySearchProductUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsInventorySearchProductUtil(this: InventorySearchProductUtil) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.ITEM_NOT_FOUND = "Item Not Found."
    discard

proc initInventorySearchProductUtil*(this: InventorySearchProductUtil) =
    this.initFieldsInventorySearchProductUtil()

proc newInventorySearchProductUtil*(): InventorySearchProductUtil =
    result = jnewNamed(InventorySearchProductUtil(), "views.generic.inventory.InventorySearchProductUtil")
    initInventorySearchProductUtil(result)

proc getInstance*(t: typedesc[InventorySearchProductUtil]): InventorySearchProductUtil {.discardable.} =
        return InventorySearchProductUtil.instance

method getProduct*(this: InventorySearchProductUtil, abeClientInformation: AbeClientInformationInterface, searchRequest: SearchRequest, product: string): string {.base, discardable.} =
        try:
            var inventoryEntityInterface: InventoryEntity = InventoryEntityFactory.getInstance().getInventoryEntityInstance()
            var itemInterface: ItemInterface = inventoryEntityInterface.getItem(product)
            if (not jIsNil(itemInterface)):
                var viewDocumentInterface: TransformDocumentInterface = TransformStoreDocumentFactory.getInstance(searchRequest)
                viewDocumentInterface.getBaseNode().appendChild(newBasicItemView(itemInterface, newBasicArrayListD()).toXmlNode(viewDocumentInterface.getDoc()))
                var success: string = XmlDocumentHelper.toString(viewDocumentInterface.getDoc())
                var outputStr: string = newStoreTransformer(abeClientInformation, TransformInfoInterface(JObject(newTransformInfoHttpSearch(searchRequest)))).translate(success)
                return outputStr
            else:
                return this.ITEM_NOT_FOUND
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGINGERROR):
                this.logUtil.put(this.commonStrings.FAILURE, this, "getProduct", e)
            raise newJException("Exception", "Failed to getProduct")

when defined(jStaticCheck):
    proc jStaticCheckInventorySearchProductUtil() {.used.} =
        discard InventorySearchProductUtil.getInstance()
        discard InventorySearchProductUtil.instance


when defined(jClinits):
    proc jclinitInventorySearchProductUtil*() =
        discard InventorySearchProductUtil.instance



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
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    InventoryView* = ref object of HttpStoreComponentView
        logUtilOfInventoryView*: LogUtil

converter jAsDomNodeInterface*(value: InventoryView): DomNodeInterface = cast[DomNodeInterface](value)
proc newInventoryView*(transformInfoInterface: TransformInfoInterface): InventoryView
proc initInventoryView*(this: InventoryView, transformInfoInterface: TransformInfoInterface)
method toXmlNode*(this: InventoryView, document: Document): Node {.base, discardable.}
method addDomNodeInterfaces*(this: InventoryView) {.base.}
method view*(this: InventoryView): string {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/user/commerce/inventory/InventoryData as InventoryDataModule
export InventoryDataModule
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
import org/allbinary/logic/control/search/SearchData as SearchDataModule
export SearchDataModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsInventoryView(this: InventoryView) =
    this.logUtilOfInventoryView = LogUtil.getInstance()
    discard

proc initInventoryView*(this: InventoryView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsInventoryView()

proc newInventoryView*(transformInfoInterface: TransformInfoInterface): InventoryView =
    result = jnewNamed(InventoryView(), "views.generic.inventory.InventoryView")
    initInventoryView(result, transformInfoInterface)

method toXmlNode*(this: InventoryView, document: Document): Node {.base, discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfInventoryView.putF("Starting", this, "toXmlNode")
            var inventoryEntityInterface: InventoryEntity = InventoryEntityFactory.getInstance().getInventoryEntityInstance()
            var inventoryNode: Node = document.createElement(InventoryData.INVENTORY)
            var itemVector: BasicArrayList = inventoryEntityInterface.getItems(StoreFrontFactory.getInstance(this.getTransformInfoInterface().getStoreName()))
            inventoryNode.appendChild(ModDomHelper.createNameValueNodes(document, SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, itemVector.size().toString()))
            let size: int32 = itemVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var itemInterface: ItemInterface = ItemInterface(JObject(itemVector.get(index)))
                    if (not jIsNil(itemInterface)):
                        var node: Node = newBasicItemView(itemInterface, newBasicArrayListD()).toXmlNode(document)
                        inventoryNode.appendChild(node)
                        discard
                    else:
                        this.logUtilOfInventoryView.putF("Inventory", this, "toXmlNode")
            return inventoryNode
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInventoryView.put(this.commonStrings.FAILURE, this, "toXmlNode", e)
            raise e

method addDomNodeInterfaces*(this: InventoryView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))

method view*(this: InventoryView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to view Inventory"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfInventoryView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            return error

when declared(newInventoryViewHook1):
    newInventoryViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newInventoryView(transformInfoInterface)


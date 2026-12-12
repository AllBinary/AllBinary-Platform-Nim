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
# package views.generic.basket

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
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
    BasketView* = ref object of HttpStoreComponentView
        logUtilOfBasketView*: LogUtil
        request*: HttpServletRequest

converter jAsDomNodeInterface*(value: BasketView): DomNodeInterface = cast[DomNodeInterface](value)
proc newBasketView*(transformInfoInterface: TransformInfoInterface): BasketView
proc initBasketView*(this: BasketView, transformInfoInterface: TransformInfoInterface)
method toXmlNode*(this: BasketView, document: Document): Node {.base, discardable.}
method addDomNodeInterfaces*(this: BasketView) {.base.}
method view*(this: BasketView): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/user/commerce/inventory/basket/BasketData as BasketDataModule
export BasketDataModule
import org/allbinary/business/user/commerce/inventory/basket/BasketInterface as BasketInterfaceModule
export BasketInterfaceModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemView as BasicItemViewModule
export BasicItemViewModule
import org/allbinary/business/user/commerce/inventory/item/ItemInterface as ItemInterfaceModule
export ItemInterfaceModule
import org/allbinary/business/user/commerce/money/Money as MoneyModule
export MoneyModule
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
proc initFieldsBasketView(this: BasketView) =
    this.logUtilOfBasketView = LogUtil.getInstance()
    
    discard

proc initBasketView*(this: BasketView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsBasketView()
        this.request = HttpServletRequest(JObject(this.getPageContext().getRequest()))

proc newBasketView*(transformInfoInterface: TransformInfoInterface): BasketView =
    result = jnewNamed(BasketView(), "views.generic.basket.BasketView")
    initBasketView(result, transformInfoInterface)

method toXmlNode*(this: BasketView, document: Document): Node {.base, discardable.} =
        try:
            var inventoryEntity: InventoryEntity = InventoryEntityFactory.getInstance().getInventoryEntityInstance()
            var basketInterface: BasketInterface = this.getWeblisketSession().getOrder().getBasket()
            var basketNode: Node = document.createElement(BasketData.BASKET)
            var itemsAndNumberInBasket: HashMap = basketInterface.getItems()
            var numberOfResults: int32 = 1
            var items: Set = itemsAndNumberInBasket.keySet()
            let productArray: JArray[JObject] = items.toArray()
            let size: int32 = productArray.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var product: string = jNewString(jCastString(productArray[index]))
                    var itemInterface: ItemInterface = inventoryEntity.getItem(product)
                    if (not jIsNil(itemInterface)):
                        var basicItemView: BasicItemView = newBasicItemView(itemInterface, newBasicArrayListD())
                        var node: Node = basicItemView.toXmlNode(document)
                        var numberInBasket: string = basketInterface.getNumberOf(product).toString()
                        node.appendChild(ModDomHelper.createNameValueNodes(document, BasketData.ITEMTOTALINBASKET, numberInBasket))
                        var itemPrice: Money = itemInterface.getPrice()
                        var itemTotal: Money = newMoney(itemPrice)
                        itemTotal.multiply(basketInterface.getNumberOf(product).intValue())
                        node.appendChild(ModDomHelper.createNameValueNodes(document, BasketData.ITEMTOTAL, itemTotal.toString()))
                        basketNode.appendChild(node)
                        discard
                    else:
                        this.logUtilOfBasketView.putF(jstr("Product Failed: ") & jstr(product), this, "toXmlNode")
                    numberOfResults = numberOfResults +% 1
            var totalNumberNode: Node = document.createElement(SearchData.TOTAL_NUMBER_ITEMS)
            var totalNumberTextNode: Node = document.createTextNode(basketInterface.getNumberOfItems().toString())
            totalNumberNode.appendChild(totalNumberTextNode)
            var totalWeightNode: Node = document.createElement(BasketData.TOTALWEIGHT)
            var totalWeightTextNode: Node = document.createTextNode(basketInterface.getTotalWeight().toString())
            totalWeightNode.appendChild(totalWeightTextNode)
            var subTotalNode: Node = document.createElement(BasketData.SUBTOTAL)
            var subTotalTextNode: Node = document.createTextNode(basketInterface.getSubTotal().toString())
            subTotalNode.appendChild(subTotalTextNode)
            basketNode.appendChild(totalNumberNode)
            basketNode.appendChild(totalWeightNode)
            basketNode.appendChild(subTotalNode)
            return basketNode
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR):
                this.logUtilOfBasketView.put(this.commonStrings.FAILURE, this, "toXmlNode", e)
            raise e

method addDomNodeInterfaces*(this: BasketView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))

method view*(this: BasketView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfBasketView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newBasketViewHook1):
    newBasketViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newBasketView(transformInfoInterface)


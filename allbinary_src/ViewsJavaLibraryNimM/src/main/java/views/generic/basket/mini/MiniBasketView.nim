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
# package views.generic.basket.mini

{.warning[UnusedImport]: off.}
import allbinary_java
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
    MiniBasketView* = ref object of HttpStoreComponentView
        logUtilOfMiniBasketView*: LogUtil

converter jAsDomNodeInterface*(value: MiniBasketView): DomNodeInterface = cast[DomNodeInterface](value)
proc newMiniBasketView*(transformInfoInterface: TransformInfoInterface): MiniBasketView
proc initMiniBasketView*(this: MiniBasketView, transformInfoInterface: TransformInfoInterface)
method toXmlNode*(this: MiniBasketView, document: Document): Node {.base, discardable.}
method addDomNodeInterfaces*(this: MiniBasketView) {.base.}
method view*(this: MiniBasketView): string {.discardable.}

import org/allbinary/business/user/commerce/inventory/basket/BasketData as BasketDataModule
export BasketDataModule
import org/allbinary/business/user/commerce/inventory/basket/BasketInterface as BasketInterfaceModule
export BasketInterfaceModule
import org/allbinary/logic/control/search/SearchData as SearchDataModule
export SearchDataModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsMiniBasketView(this: MiniBasketView) =
    this.logUtilOfMiniBasketView = LogUtil.getInstance()
    discard

proc initMiniBasketView*(this: MiniBasketView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsMiniBasketView()

proc newMiniBasketView*(transformInfoInterface: TransformInfoInterface): MiniBasketView =
    result = jnewNamed(MiniBasketView(), "views.generic.basket.mini.MiniBasketView")
    initMiniBasketView(result, transformInfoInterface)

method toXmlNode*(this: MiniBasketView, document: Document): Node {.base, discardable.} =
        try:
            var basketInterface: BasketInterface = this.getWeblisketSession().getOrder().getBasket()
            var basketNode: Node = document.createElement(BasketData.BASKET)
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
                this.logUtilOfMiniBasketView.put(this.commonStrings.FAILURE, this, "toXmlNode", e)
            raise e

method addDomNodeInterfaces*(this: MiniBasketView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))

method view*(this: MiniBasketView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfMiniBasketView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newMiniBasketViewHook1):
    newMiniBasketViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newMiniBasketView(transformInfoInterface)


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
# package org.allbinary.business.context.modules.storefront.statistics.orders.history

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/context/modules/storefront/statistics/orders/history/StoreFrontOrdersHistoryStatisticsInterface as StoreFrontOrdersHistoryStatisticsInterfaceModule
export StoreFrontOrdersHistoryStatisticsInterfaceModule

type
    StoreFrontOrdersHistoryStatisticsView* = ref object of DomNodeInterface
        storeFrontOrdersHistoryStatisticsInterface*: StoreFrontOrdersHistoryStatisticsInterface

proc newStoreFrontOrdersHistoryStatisticsView*(storeFrontOrdersHistoryStatisticsInterface: StoreFrontOrdersHistoryStatisticsInterface): StoreFrontOrdersHistoryStatisticsView
proc initStoreFrontOrdersHistoryStatisticsView*(this: StoreFrontOrdersHistoryStatisticsView, storeFrontOrdersHistoryStatisticsInterface: StoreFrontOrdersHistoryStatisticsInterface)
method toXmlNode*(this: StoreFrontOrdersHistoryStatisticsView, document: Document): Node {.discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/business/context/modules/storefront/statistics/orders/history/StoreFrontOrdersHistoryStatisticsData as StoreFrontOrdersHistoryStatisticsDataModule
export StoreFrontOrdersHistoryStatisticsDataModule


# Java field initializers run after the base initializer
proc initFieldsStoreFrontOrdersHistoryStatisticsView(this: StoreFrontOrdersHistoryStatisticsView) =
    
    discard

proc initStoreFrontOrdersHistoryStatisticsView*(this: StoreFrontOrdersHistoryStatisticsView, storeFrontOrdersHistoryStatisticsInterface: StoreFrontOrdersHistoryStatisticsInterface) =
        this.initFieldsStoreFrontOrdersHistoryStatisticsView()
        this.storeFrontOrdersHistoryStatisticsInterface = storeFrontOrdersHistoryStatisticsInterface

proc newStoreFrontOrdersHistoryStatisticsView*(storeFrontOrdersHistoryStatisticsInterface: StoreFrontOrdersHistoryStatisticsInterface): StoreFrontOrdersHistoryStatisticsView =
    result = jnewNamed(StoreFrontOrdersHistoryStatisticsView(), "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsView")
    initStoreFrontOrdersHistoryStatisticsView(result, storeFrontOrdersHistoryStatisticsInterface)

method toXmlNode*(this: StoreFrontOrdersHistoryStatisticsView, document: Document): Node {.discardable.} =
        var hashMap: HashMap = this.storeFrontOrdersHistoryStatisticsInterface.toHashMap()
        var node: Node = ModDomHelper.createNameValueNodes(document, StoreFrontOrdersHistoryStatisticsData.getInstance().NAME, hashMap)
        return node


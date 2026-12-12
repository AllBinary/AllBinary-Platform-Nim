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
# package org.allbinary.business.context.modules.storefront.statistics.inventory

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
import org/allbinary/business/context/modules/storefront/statistics/inventory/StoreFrontInventoryStatisticsInterface as StoreFrontInventoryStatisticsInterfaceModule
export StoreFrontInventoryStatisticsInterfaceModule

type
    StoreFrontInventoryStatisticsView* = ref object of DomNodeInterface
        storeFrontInventoryStatisticsInterface*: StoreFrontInventoryStatisticsInterface

proc newStoreFrontInventoryStatisticsView*(storeFrontInventoryStatisticsInterface: StoreFrontInventoryStatisticsInterface): StoreFrontInventoryStatisticsView
proc initStoreFrontInventoryStatisticsView*(this: StoreFrontInventoryStatisticsView, storeFrontInventoryStatisticsInterface: StoreFrontInventoryStatisticsInterface)
method toXmlNode*(this: StoreFrontInventoryStatisticsView, document: Document): Node {.discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/business/context/modules/storefront/statistics/inventory/StoreFrontInventoryStatisticsData as StoreFrontInventoryStatisticsDataModule
export StoreFrontInventoryStatisticsDataModule


# Java field initializers run after the base initializer
proc initFieldsStoreFrontInventoryStatisticsView(this: StoreFrontInventoryStatisticsView) =
    
    discard

proc initStoreFrontInventoryStatisticsView*(this: StoreFrontInventoryStatisticsView, storeFrontInventoryStatisticsInterface: StoreFrontInventoryStatisticsInterface) =
        this.initFieldsStoreFrontInventoryStatisticsView()
        this.storeFrontInventoryStatisticsInterface = storeFrontInventoryStatisticsInterface

proc newStoreFrontInventoryStatisticsView*(storeFrontInventoryStatisticsInterface: StoreFrontInventoryStatisticsInterface): StoreFrontInventoryStatisticsView =
    result = jnewNamed(StoreFrontInventoryStatisticsView(), "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsView")
    initStoreFrontInventoryStatisticsView(result, storeFrontInventoryStatisticsInterface)

method toXmlNode*(this: StoreFrontInventoryStatisticsView, document: Document): Node {.discardable.} =
        var hashMap: HashMap = this.storeFrontInventoryStatisticsInterface.toHashMap()
        var node: Node = ModDomHelper.createNameValueNodes(document, StoreFrontInventoryStatisticsData.getInstance().NAME, hashMap)
        return node


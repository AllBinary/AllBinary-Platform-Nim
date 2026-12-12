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
# package org.allbinary.business.context.modules.storefront.statistics.advertisements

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
import org/allbinary/business/context/modules/storefront/statistics/advertisements/StoreFrontAdvertisementsStatisticsInterface as StoreFrontAdvertisementsStatisticsInterfaceModule
export StoreFrontAdvertisementsStatisticsInterfaceModule

type
    StoreFrontAdvertisementsStatisticsView* = ref object of DomNodeInterface
        storeFrontAdvertisementsStatisticsInterface*: StoreFrontAdvertisementsStatisticsInterface

proc newStoreFrontAdvertisementsStatisticsView*(storeFrontAdvertisementsStatisticsInterface: StoreFrontAdvertisementsStatisticsInterface): StoreFrontAdvertisementsStatisticsView
proc initStoreFrontAdvertisementsStatisticsView*(this: StoreFrontAdvertisementsStatisticsView, storeFrontAdvertisementsStatisticsInterface: StoreFrontAdvertisementsStatisticsInterface)
method toXmlNode*(this: StoreFrontAdvertisementsStatisticsView, document: Document): Node {.discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/business/context/modules/storefront/statistics/advertisements/StoreFrontAdvertisementsStatisticsData as StoreFrontAdvertisementsStatisticsDataModule
export StoreFrontAdvertisementsStatisticsDataModule


# Java field initializers run after the base initializer
proc initFieldsStoreFrontAdvertisementsStatisticsView(this: StoreFrontAdvertisementsStatisticsView) =
    
    discard

proc initStoreFrontAdvertisementsStatisticsView*(this: StoreFrontAdvertisementsStatisticsView, storeFrontAdvertisementsStatisticsInterface: StoreFrontAdvertisementsStatisticsInterface) =
        this.initFieldsStoreFrontAdvertisementsStatisticsView()
        this.storeFrontAdvertisementsStatisticsInterface = storeFrontAdvertisementsStatisticsInterface

proc newStoreFrontAdvertisementsStatisticsView*(storeFrontAdvertisementsStatisticsInterface: StoreFrontAdvertisementsStatisticsInterface): StoreFrontAdvertisementsStatisticsView =
    result = jnewNamed(StoreFrontAdvertisementsStatisticsView(), "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsView")
    initStoreFrontAdvertisementsStatisticsView(result, storeFrontAdvertisementsStatisticsInterface)

method toXmlNode*(this: StoreFrontAdvertisementsStatisticsView, document: Document): Node {.discardable.} =
        var hashMap: HashMap = this.storeFrontAdvertisementsStatisticsInterface.toHashMap()
        var node: Node = ModDomHelper.createNameValueNodes(document, StoreFrontAdvertisementsStatisticsData.getInstance().NAME, hashMap)
        return node


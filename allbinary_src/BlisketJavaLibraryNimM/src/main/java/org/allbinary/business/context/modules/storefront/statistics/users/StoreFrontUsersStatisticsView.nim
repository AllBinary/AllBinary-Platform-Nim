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
# package org.allbinary.business.context.modules.storefront.statistics.users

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
import org/allbinary/business/context/modules/storefront/statistics/users/StoreFrontUsersStatisticsInterface as StoreFrontUsersStatisticsInterfaceModule
export StoreFrontUsersStatisticsInterfaceModule

type
    StoreFrontUsersStatisticsView* = ref object of DomNodeInterface
        storeFrontUsersStatisticsInterface*: StoreFrontUsersStatisticsInterface

proc newStoreFrontUsersStatisticsView*(storeFrontUsersStatisticsInterface: StoreFrontUsersStatisticsInterface): StoreFrontUsersStatisticsView
proc initStoreFrontUsersStatisticsView*(this: StoreFrontUsersStatisticsView, storeFrontUsersStatisticsInterface: StoreFrontUsersStatisticsInterface)
method toXmlNode*(this: StoreFrontUsersStatisticsView, document: Document): Node {.discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/business/context/modules/storefront/statistics/users/StoreFrontUsersStatisticsData as StoreFrontUsersStatisticsDataModule
export StoreFrontUsersStatisticsDataModule


# Java field initializers run after the base initializer
proc initFieldsStoreFrontUsersStatisticsView(this: StoreFrontUsersStatisticsView) =
    
    discard

proc initStoreFrontUsersStatisticsView*(this: StoreFrontUsersStatisticsView, storeFrontUsersStatisticsInterface: StoreFrontUsersStatisticsInterface) =
        this.initFieldsStoreFrontUsersStatisticsView()
        this.storeFrontUsersStatisticsInterface = storeFrontUsersStatisticsInterface

proc newStoreFrontUsersStatisticsView*(storeFrontUsersStatisticsInterface: StoreFrontUsersStatisticsInterface): StoreFrontUsersStatisticsView =
    result = jnewNamed(StoreFrontUsersStatisticsView(), "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsView")
    initStoreFrontUsersStatisticsView(result, storeFrontUsersStatisticsInterface)

method toXmlNode*(this: StoreFrontUsersStatisticsView, document: Document): Node {.discardable.} =
        var hashMap: HashMap = this.storeFrontUsersStatisticsInterface.toHashMap()
        var node: Node = ModDomHelper.createNameValueNodes(document, StoreFrontUsersStatisticsData.getInstance().NAME, hashMap)
        return node


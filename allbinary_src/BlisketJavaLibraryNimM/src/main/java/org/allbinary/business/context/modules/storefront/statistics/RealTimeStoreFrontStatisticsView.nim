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
# package org.allbinary.business.context.modules.storefront.statistics

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/user/role/UserRole as UserRoleModule
export UserRoleModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/context/modules/storefront/statistics/StoreFrontStatisticsInterface as StoreFrontStatisticsInterfaceModule
export StoreFrontStatisticsInterfaceModule

type
    RealTimeStoreFrontStatisticsView* = ref object of DomNodeInterface
        storeFrontStatisticsInterface*: StoreFrontStatisticsInterface
        userRole*: UserRole

proc newRealTimeStoreFrontStatisticsView*(storeFrontStatisticsInterface: StoreFrontStatisticsInterface, userRole: UserRole): RealTimeStoreFrontStatisticsView
proc initRealTimeStoreFrontStatisticsView*(this: RealTimeStoreFrontStatisticsView, storeFrontStatisticsInterface: StoreFrontStatisticsInterface, userRole: UserRole)
method toXmlNode*(this: RealTimeStoreFrontStatisticsView, document: Document): Node {.discardable.}

import org/allbinary/business/context/modules/storefront/statistics/advertisements/StoreFrontAdvertisementsStatisticsInterface as StoreFrontAdvertisementsStatisticsInterfaceModule
export StoreFrontAdvertisementsStatisticsInterfaceModule
import org/allbinary/business/context/modules/storefront/statistics/advertisements/StoreFrontAdvertisementsStatisticsView as StoreFrontAdvertisementsStatisticsViewModule
export StoreFrontAdvertisementsStatisticsViewModule
import org/allbinary/business/context/modules/storefront/statistics/inventory/StoreFrontInventoryStatisticsInterface as StoreFrontInventoryStatisticsInterfaceModule
export StoreFrontInventoryStatisticsInterfaceModule
import org/allbinary/business/context/modules/storefront/statistics/inventory/StoreFrontInventoryStatisticsView as StoreFrontInventoryStatisticsViewModule
export StoreFrontInventoryStatisticsViewModule
import org/allbinary/business/context/modules/storefront/statistics/orders/history/StoreFrontOrdersHistoryStatisticsInterface as StoreFrontOrdersHistoryStatisticsInterfaceModule
export StoreFrontOrdersHistoryStatisticsInterfaceModule
import org/allbinary/business/context/modules/storefront/statistics/orders/history/StoreFrontOrdersHistoryStatisticsView as StoreFrontOrdersHistoryStatisticsViewModule
export StoreFrontOrdersHistoryStatisticsViewModule
import org/allbinary/business/context/modules/storefront/statistics/users/StoreFrontUsersStatisticsInterface as StoreFrontUsersStatisticsInterfaceModule
export StoreFrontUsersStatisticsInterfaceModule
import org/allbinary/business/context/modules/storefront/statistics/users/StoreFrontUsersStatisticsView as StoreFrontUsersStatisticsViewModule
export StoreFrontUsersStatisticsViewModule
import org/allbinary/business/user/role/UserRoleFactory as UserRoleFactoryModule
export UserRoleFactoryModule
import org/allbinary/business/context/modules/storefront/statistics/StoreFrontStatisticsData as StoreFrontStatisticsDataModule
export StoreFrontStatisticsDataModule


# Java field initializers run after the base initializer
proc initFieldsRealTimeStoreFrontStatisticsView(this: RealTimeStoreFrontStatisticsView) =
    
    
    discard

proc initRealTimeStoreFrontStatisticsView*(this: RealTimeStoreFrontStatisticsView, storeFrontStatisticsInterface: StoreFrontStatisticsInterface, userRole: UserRole) =
        this.initFieldsRealTimeStoreFrontStatisticsView()
        this.storeFrontStatisticsInterface = storeFrontStatisticsInterface
        this.userRole = userRole

proc newRealTimeStoreFrontStatisticsView*(storeFrontStatisticsInterface: StoreFrontStatisticsInterface, userRole: UserRole): RealTimeStoreFrontStatisticsView =
    result = jnewNamed(RealTimeStoreFrontStatisticsView(), "org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatisticsView")
    initRealTimeStoreFrontStatisticsView(result, storeFrontStatisticsInterface, userRole)

method toXmlNode*(this: RealTimeStoreFrontStatisticsView, document: Document): Node {.discardable.} =
        var node: Node = document.createElement(StoreFrontStatisticsData.getInstance().NAME)
        var storeFrontAdvertisementsStatisticsInterface: StoreFrontAdvertisementsStatisticsInterface = this.storeFrontStatisticsInterface.getAdvertisements()
        var storeFrontAdvertisementsStatisticsDomNodeInterface: DomNodeInterface = newStoreFrontAdvertisementsStatisticsView(storeFrontAdvertisementsStatisticsInterface)
        node.appendChild(storeFrontAdvertisementsStatisticsDomNodeInterface.toXmlNode(document))
        var storeFrontInventoryStatisticsInterface: StoreFrontInventoryStatisticsInterface = this.storeFrontStatisticsInterface.getInventory()
        var storeFrontInventoryStatisticsDomNodeInterface: DomNodeInterface = newStoreFrontInventoryStatisticsView(storeFrontInventoryStatisticsInterface)
        node.appendChild(storeFrontInventoryStatisticsDomNodeInterface.toXmlNode(document))
        var storeFrontOrdersHistoryStatisticsInterface: StoreFrontOrdersHistoryStatisticsInterface = this.storeFrontStatisticsInterface.getOrders()
        var storeFrontOrdersHistoryStatisticsDomNodeInterface: DomNodeInterface = newStoreFrontOrdersHistoryStatisticsView(storeFrontOrdersHistoryStatisticsInterface)
        node.appendChild(storeFrontOrdersHistoryStatisticsDomNodeInterface.toXmlNode(document))
        if (jSame(this.userRole, UserRoleFactory.getInstance().ADMINISTRATOR)):
            var storeFrontUsersStatisticsInterface: StoreFrontUsersStatisticsInterface = this.storeFrontStatisticsInterface.getUsers()
            var storeFrontUsersStatisticsDomNodeInterface: DomNodeInterface = newStoreFrontUsersStatisticsView(storeFrontUsersStatisticsInterface)
            node.appendChild(storeFrontUsersStatisticsDomNodeInterface.toXmlNode(document))
        return node


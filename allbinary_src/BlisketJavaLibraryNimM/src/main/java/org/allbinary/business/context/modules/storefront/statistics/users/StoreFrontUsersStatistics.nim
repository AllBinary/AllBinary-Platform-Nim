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
import java/lang/Long as LongModule
export LongModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/role/UserRole as UserRoleModule
export UserRoleModule
import org/allbinary/business/context/modules/storefront/statistics/users/StoreFrontUsersStatisticsInterface as StoreFrontUsersStatisticsInterfaceModule
export StoreFrontUsersStatisticsInterfaceModule

type
    StoreFrontUsersStatistics* = ref object of StoreFrontUsersStatisticsInterface
        totalNumberOfUsers*: int64
        totalUsersByRoleHashMap*: HashMap

proc newStoreFrontUsersStatistics*(storeFrontInterface: StoreFrontInterface): StoreFrontUsersStatistics
proc initStoreFrontUsersStatistics*(this: StoreFrontUsersStatistics, storeFrontInterface: StoreFrontInterface)
method getNewTotal*(this: StoreFrontUsersStatistics, userRole: UserRole): int64 {.base, discardable.}
method getNumberOfUsers*(this: StoreFrontUsersStatistics): int64 {.discardable.}
method getNumberOfUsersByRole*(this: StoreFrontUsersStatistics, role: string): int64 {.discardable.}
method toHashMap*(this: StoreFrontUsersStatistics): HashMap {.discardable.}
method toVector*(this: StoreFrontUsersStatistics): BasicArrayList {.discardable.}
method getKey*(this: StoreFrontUsersStatistics): JObject {.discardable.}

import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule
import org/allbinary/data/tables/user/UserEntityFactory as UserEntityFactoryModule
export UserEntityFactoryModule
import org/allbinary/data/tables/user/UserEntityInterface as UserEntityInterfaceModule
export UserEntityInterfaceModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/business/context/modules/storefront/statistics/users/StoreFrontUsersStatisticsData as StoreFrontUsersStatisticsDataModule
export StoreFrontUsersStatisticsDataModule


# Java field initializers run after the base initializer
proc initFieldsStoreFrontUsersStatistics(this: StoreFrontUsersStatistics) =
    
    
    discard

proc initStoreFrontUsersStatistics*(this: StoreFrontUsersStatistics, storeFrontInterface: StoreFrontInterface) =
        this.initFieldsStoreFrontUsersStatistics()
        this.totalUsersByRoleHashMap = StdUtil.getInstance().createHashMap()
        let userEntityInterface: UserEntityInterface = UserEntityFactory.getInstance()
        let userVector: BasicArrayList = userEntityInterface.getCustomers()
        this.totalNumberOfUsers = userVector.size()
        let size: int32 = userVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var userInterface: UserInterface = UserInterface(JObject(userVector.get(index)))
                var nextUserRole: UserRole = userInterface.getRole()
                var currentNumberOfUsersForRole: int64 = jUnboxLong(this.getNewTotal(nextUserRole))
                this.totalUsersByRoleHashMap.put(nextUserRole, currentNumberOfUsersForRole)

proc newStoreFrontUsersStatistics*(storeFrontInterface: StoreFrontInterface): StoreFrontUsersStatistics =
    result = jnewNamed(StoreFrontUsersStatistics(), "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatistics")
    initStoreFrontUsersStatistics(result, storeFrontInterface)

method getNewTotal*(this: StoreFrontUsersStatistics, userRole: UserRole): int64 {.base, discardable.} =
        var numberOfUsersForRoleLong: int64 = jUnboxLong(this.totalUsersByRoleHashMap.get(userRole))
        if (jIsNil(numberOfUsersForRoleLong)):
            numberOfUsersForRoleLong = 0
        return numberOfUsersForRoleLong.longValue() +% 1

method getNumberOfUsers*(this: StoreFrontUsersStatistics): int64 {.discardable.} =
        return this.totalNumberOfUsers

method getNumberOfUsersByRole*(this: StoreFrontUsersStatistics, role: string): int64 {.discardable.} =
        var totalForRole: int64 = jUnboxLong(this.totalUsersByRoleHashMap.get(role))
        return totalForRole

method toHashMap*(this: StoreFrontUsersStatistics): HashMap {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(StoreFrontUsersStatisticsData.getInstance().NUMBEROFUSERS, this.getNumberOfUsers().toString())
        var setOfUserRoles: Set = this.totalUsersByRoleHashMap.keySet()
        var nextUserRole: UserRole = nil
        let userRoleArray: JArray[JObject] = setOfUserRoles.toArray()
        let size: int32 = userRoleArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                nextUserRole = UserRole(JObject(userRoleArray[index]))
                var totalForRole: int64 = jUnboxLong(this.totalUsersByRoleHashMap.get(nextUserRole))
                hashMap.put(nextUserRole.toString(), totalForRole.toString())
        return hashMap

method toVector*(this: StoreFrontUsersStatistics): BasicArrayList {.discardable.} =
        return nil

method getKey*(this: StoreFrontUsersStatistics): JObject {.discardable.} =
        return nil


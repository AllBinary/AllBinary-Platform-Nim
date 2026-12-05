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
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule

#import org.allbinary.business.user.commerce.money.Money;
type
    StoreFrontUsersStatisticsInterface* = ref object of TableMappingInterface

proc newStoreFrontUsersStatisticsInterface*(): StoreFrontUsersStatisticsInterface = StoreFrontUsersStatisticsInterface()



method getNumberOfUsers*(this: StoreFrontUsersStatisticsInterface): int64 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getNumberOfUsers")

method getNumberOfUsersByRole*(this: StoreFrontUsersStatisticsInterface, role: string): int64 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getNumberOfUsersByRole")


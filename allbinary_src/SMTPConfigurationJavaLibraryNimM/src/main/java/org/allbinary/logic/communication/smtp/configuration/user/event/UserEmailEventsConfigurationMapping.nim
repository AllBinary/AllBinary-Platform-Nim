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
# package org.allbinary.logic.communication.smtp.configuration.user.event

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfigurationInterface as UserEmailEventsConfigurationInterfaceModule
export UserEmailEventsConfigurationInterfaceModule

type
    UserEmailEventsConfigurationMapping* = ref object of TableMappingInterface
        userEmailEventsConfigurationInterface*: UserEmailEventsConfigurationInterface

proc newUserEmailEventsConfigurationMapping*(userEmailEventsConfigurationInterface: UserEmailEventsConfigurationInterface): UserEmailEventsConfigurationMapping
proc initUserEmailEventsConfigurationMapping*(this: UserEmailEventsConfigurationMapping, userEmailEventsConfigurationInterface: UserEmailEventsConfigurationInterface)
method toHashMap*(this: UserEmailEventsConfigurationMapping): HashMap {.discardable.}
method getKey*(this: UserEmailEventsConfigurationMapping): JObject {.discardable.}
method toVector*(this: UserEmailEventsConfigurationMapping): BasicArrayList {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventsConfigurationData as UserEmailEventsConfigurationDataModule
export UserEmailEventsConfigurationDataModule


# Java field initializers run after the base initializer
proc initFieldsUserEmailEventsConfigurationMapping(this: UserEmailEventsConfigurationMapping) =
    
    discard

proc initUserEmailEventsConfigurationMapping*(this: UserEmailEventsConfigurationMapping, userEmailEventsConfigurationInterface: UserEmailEventsConfigurationInterface) =
        this.initFieldsUserEmailEventsConfigurationMapping()
        this.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface

proc newUserEmailEventsConfigurationMapping*(userEmailEventsConfigurationInterface: UserEmailEventsConfigurationInterface): UserEmailEventsConfigurationMapping =
    result = jnewNamed(UserEmailEventsConfigurationMapping(), "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationMapping")
    initUserEmailEventsConfigurationMapping(result, userEmailEventsConfigurationInterface)

method toHashMap*(this: UserEmailEventsConfigurationMapping): HashMap {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        return hashMap

method getKey*(this: UserEmailEventsConfigurationMapping): JObject {.discardable.} =
        return UserEmailEventsConfigurationData.NAME

method toVector*(this: UserEmailEventsConfigurationMapping): BasicArrayList {.discardable.} =
        var vector: BasicArrayList = newBasicArrayListD()
        return vector


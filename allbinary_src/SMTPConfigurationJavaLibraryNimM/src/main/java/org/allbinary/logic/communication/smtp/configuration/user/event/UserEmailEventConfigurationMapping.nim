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
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventConfigurationInterface as UserEmailEventConfigurationInterfaceModule
export UserEmailEventConfigurationInterfaceModule

type
    UserEmailEventConfigurationMapping* = ref object of TableMappingInterface
        userEmailEventConfigurationInterface*: UserEmailEventConfigurationInterface

proc newUserEmailEventConfigurationMapping*(userEmailEventConfigurationInterface: UserEmailEventConfigurationInterface): UserEmailEventConfigurationMapping
proc initUserEmailEventConfigurationMapping*(this: UserEmailEventConfigurationMapping, userEmailEventConfigurationInterface: UserEmailEventConfigurationInterface)
method toHashMap*(this: UserEmailEventConfigurationMapping): HashMap {.discardable.}
method getKey*(this: UserEmailEventConfigurationMapping): JObject {.discardable.}
method toVector*(this: UserEmailEventConfigurationMapping): BasicArrayList {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/smtp/configuration/user/event/UserEmailEventConfigurationData as UserEmailEventConfigurationDataModule
export UserEmailEventConfigurationDataModule


# Java field initializers run after the base initializer
proc initFieldsUserEmailEventConfigurationMapping(this: UserEmailEventConfigurationMapping) =
    
    discard

proc initUserEmailEventConfigurationMapping*(this: UserEmailEventConfigurationMapping, userEmailEventConfigurationInterface: UserEmailEventConfigurationInterface) =
        this.initFieldsUserEmailEventConfigurationMapping()
        this.userEmailEventConfigurationInterface = userEmailEventConfigurationInterface

proc newUserEmailEventConfigurationMapping*(userEmailEventConfigurationInterface: UserEmailEventConfigurationInterface): UserEmailEventConfigurationMapping =
    result = jnewNamed(UserEmailEventConfigurationMapping(), "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationMapping")
    initUserEmailEventConfigurationMapping(result, userEmailEventConfigurationInterface)

method toHashMap*(this: UserEmailEventConfigurationMapping): HashMap {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(UserEmailEventConfigurationData.NAME, this.userEmailEventConfigurationInterface.getName())
        hashMap.put(UserEmailEventConfigurationData.LISTENER_CLASSPATH, this.userEmailEventConfigurationInterface.getEventListenerClassPath())
        return hashMap

method getKey*(this: UserEmailEventConfigurationMapping): JObject {.discardable.} =
        return UserEmailEventConfigurationData.NAME

method toVector*(this: UserEmailEventConfigurationMapping): BasicArrayList {.discardable.} =
        var vector: BasicArrayList = newBasicArrayListD()
        vector.add(this.userEmailEventConfigurationInterface.getName())
        vector.add(this.userEmailEventConfigurationInterface.getEventListenerClassPath())
        return vector


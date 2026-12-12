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
# package org.allbinary.logic.communication.smtp.configuration.user

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule
import org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfigurationInterface as UserEmailConfigurationInterfaceModule
export UserEmailConfigurationInterfaceModule

type
    UserEmailConfigurationMapping* = ref object of TableMappingInterface
        userEmailConfigurationInterface*: UserEmailConfigurationInterface

proc newUserEmailConfigurationMapping*(userEmailConfigurationInterface: UserEmailConfigurationInterface): UserEmailConfigurationMapping
proc initUserEmailConfigurationMapping*(this: UserEmailConfigurationMapping, userEmailConfigurationInterface: UserEmailConfigurationInterface)
method toHashMap*(this: UserEmailConfigurationMapping): HashMap {.discardable.}
method getKey*(this: UserEmailConfigurationMapping): JObject {.discardable.}
method toVector*(this: UserEmailConfigurationMapping): BasicArrayList {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfigurationData as UserEmailConfigurationDataModule
export UserEmailConfigurationDataModule


# Java field initializers run after the base initializer
proc initFieldsUserEmailConfigurationMapping(this: UserEmailConfigurationMapping) =
    
    discard

proc initUserEmailConfigurationMapping*(this: UserEmailConfigurationMapping, userEmailConfigurationInterface: UserEmailConfigurationInterface) =
        this.initFieldsUserEmailConfigurationMapping()
        this.userEmailConfigurationInterface = userEmailConfigurationInterface

proc newUserEmailConfigurationMapping*(userEmailConfigurationInterface: UserEmailConfigurationInterface): UserEmailConfigurationMapping =
    result = jnewNamed(UserEmailConfigurationMapping(), "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationMapping")
    initUserEmailConfigurationMapping(result, userEmailConfigurationInterface)

method toHashMap*(this: UserEmailConfigurationMapping): HashMap {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        return hashMap

method getKey*(this: UserEmailConfigurationMapping): JObject {.discardable.} =
        return UserEmailConfigurationData.NAME

method toVector*(this: UserEmailConfigurationMapping): BasicArrayList {.discardable.} =
        var vector: BasicArrayList = newBasicArrayListD()
        return vector


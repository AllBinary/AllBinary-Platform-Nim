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
# package org.allbinary.business.user.modules.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/time/created/TimeCreated as TimeCreatedModule
export TimeCreatedModule
import org/allbinary/business/time/modified/TimeLastModified as TimeLastModifiedModule
export TimeLastModifiedModule
import org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfigurationInterface as UserEmailConfigurationInterfaceModule
export UserEmailConfigurationInterfaceModule
import org/allbinary/business/user/modules/configuration/UserConfigurationInterface as UserConfigurationInterfaceModule
export UserConfigurationInterfaceModule

type
    UserConfiguration* = ref object of UserConfigurationInterface
        userEmailConfigurationInterface*: UserEmailConfigurationInterface
        timeCreated*: TimeCreated
        timeLastModified*: TimeLastModified

proc newUserConfiguration*(): UserConfiguration
proc newUserConfiguration*(hashMap: HashMap): UserConfiguration
proc initUserConfiguration*(this: UserConfiguration)
proc initUserConfiguration*(this: UserConfiguration, hashMap: HashMap)
method getUserEmailConfigurationInterface*(this: UserConfiguration): UserEmailConfigurationInterface {.discardable.}
method setUserEmailConfigurationInterface*(this: UserConfiguration, userEmailConfigurationInterface: UserEmailConfigurationInterface)
method getTimeCreated*(this: UserConfiguration): TimeCreated {.discardable.}
method getTimeLastModified*(this: UserConfiguration): TimeLastModified {.discardable.}
method setTimeCreated*(this: UserConfiguration, timeCreated: TimeCreated)
method setTimeLastModified*(this: UserConfiguration, timeLastModified: TimeLastModified)

import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfiguration as UserEmailConfigurationModule
export UserEmailConfigurationModule


# Java field initializers run after the base initializer
proc initFieldsUserConfiguration(this: UserConfiguration) =
    
    
    
    discard

proc initUserConfiguration*(this: UserConfiguration) =
        this.initFieldsUserConfiguration()
        this.userEmailConfigurationInterface = UserEmailConfigurationInterface(JObject(newUserEmailConfiguration()))
        this.timeCreated = newTimeCreated(0)
        this.timeLastModified = newTimeLastModified(0)

proc newUserConfiguration*(): UserConfiguration =
    result = jnewNamed(UserConfiguration(), "org.allbinary.business.user.modules.configuration.UserConfiguration")
    initUserConfiguration(result)

proc initUserConfiguration*(this: UserConfiguration, hashMap: HashMap) =
        this.initFieldsUserConfiguration()
        this.userEmailConfigurationInterface = UserEmailConfigurationInterface(JObject(newUserEmailConfiguration(hashMap)))
        this.timeCreated = newTimeCreated(jCastString(hashMap.get(EntryData.getInstance().TIMECREATED)))
        this.timeLastModified = newTimeLastModified(jCastString(hashMap.get(EntryData.getInstance().LASTMODIFIED)))

proc newUserConfiguration*(hashMap: HashMap): UserConfiguration =
    result = jnewNamed(UserConfiguration(), "org.allbinary.business.user.modules.configuration.UserConfiguration")
    initUserConfiguration(result, hashMap)

method getUserEmailConfigurationInterface*(this: UserConfiguration): UserEmailConfigurationInterface {.discardable.} =
        return this.userEmailConfigurationInterface

method setUserEmailConfigurationInterface*(this: UserConfiguration, userEmailConfigurationInterface: UserEmailConfigurationInterface) =
        this.userEmailConfigurationInterface = userEmailConfigurationInterface

method getTimeCreated*(this: UserConfiguration): TimeCreated {.discardable.} =
        return this.timeCreated

method getTimeLastModified*(this: UserConfiguration): TimeLastModified {.discardable.} =
        return this.timeLastModified

method setTimeCreated*(this: UserConfiguration, timeCreated: TimeCreated) =
        this.timeCreated = timeCreated

method setTimeLastModified*(this: UserConfiguration, timeLastModified: TimeLastModified) =
        this.timeLastModified = timeLastModified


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
import org/allbinary/business/time/created/TimeCreated as TimeCreatedModule
export TimeCreatedModule
import org/allbinary/business/time/modified/TimeLastModified as TimeLastModifiedModule
export TimeLastModifiedModule
import org/allbinary/logic/communication/smtp/configuration/user/UserEmailConfigurationInterface as UserEmailConfigurationInterfaceModule
export UserEmailConfigurationInterfaceModule

type
    UserConfigurationInterface* = ref object of JObject

proc newUserConfigurationInterface*(): UserConfigurationInterface = UserConfigurationInterface()



method getUserEmailConfigurationInterface*(this: UserConfigurationInterface): UserEmailConfigurationInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUserEmailConfigurationInterface")

method setUserEmailConfigurationInterface*(this: UserConfigurationInterface, userEmailConfigurationInterface: UserEmailConfigurationInterface) {.base.} =
        raise newJException("AbstractMethodError", "setUserEmailConfigurationInterface")

method getTimeCreated*(this: UserConfigurationInterface): TimeCreated {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTimeCreated")

method getTimeLastModified*(this: UserConfigurationInterface): TimeLastModified {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTimeLastModified")

method setTimeCreated*(this: UserConfigurationInterface, timeCreated: TimeCreated) {.base.} =
        raise newJException("AbstractMethodError", "setTimeCreated")

method setTimeLastModified*(this: UserConfigurationInterface, timeLastModified: TimeLastModified) {.base.} =
        raise newJException("AbstractMethodError", "setTimeLastModified")


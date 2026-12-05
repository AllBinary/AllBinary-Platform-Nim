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

type
    UserEmailEventConfigurationInterface* = ref object of JObject

proc newUserEmailEventConfigurationInterface*(): UserEmailEventConfigurationInterface = UserEmailEventConfigurationInterface()



method getName*(this: UserEmailEventConfigurationInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method setName*(this: UserEmailEventConfigurationInterface, name: string) {.base.} =
        raise newJException("AbstractMethodError", "setName")

method getEventListenerClassPath*(this: UserEmailEventConfigurationInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getEventListenerClassPath")

method setEventListenerClassPath*(this: UserEmailEventConfigurationInterface, eventListenerClassPath: string) {.base.} =
        raise newJException("AbstractMethodError", "setEventListenerClassPath")

method log*(this: UserEmailEventConfigurationInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "log")


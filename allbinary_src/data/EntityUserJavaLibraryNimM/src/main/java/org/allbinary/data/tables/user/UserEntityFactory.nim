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
# package org.allbinary.data.tables.user

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tables/user/UserEntity as UserEntityModule
export UserEntityModule

type
    UserEntityFactory* = ref object of JObject

proc newUserEntityFactory*(): UserEntityFactory
proc initUserEntityFactory*(this: UserEntityFactory)
proc getInstance*(t: typedesc[UserEntityFactory]): UserEntity {.discardable.}

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


proc initUserEntityFactory*(this: UserEntityFactory) =
        discard
        discard

proc newUserEntityFactory*(): UserEntityFactory =
    result = jnewNamed(UserEntityFactory(), "org.allbinary.data.tables.user.UserEntityFactory")
    initUserEntityFactory(result)

proc getInstance*(t: typedesc[UserEntityFactory]): UserEntity {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            return UserEntity(JObject(newUserEntity()))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                logUtil.put(commonStrings.EXCEPTION, "UserEntityFactory", commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckUserEntityFactory() {.used.} =
        discard UserEntityFactory.getInstance()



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
# package org.allbinary.business.init.db

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/init/db/DbInitInfo as DbInitInfoModule
export DbInitInfoModule

type
    UserDbInitInfo* = ref object of DbInitInfo

proc newUserDbInitInfo*(): UserDbInitInfo
proc newUserDbInitInfo*(read: bool): UserDbInitInfo
proc initUserDbInitInfo*(this: UserDbInitInfo)
proc initUserDbInitInfo*(this: UserDbInitInfo, read: bool)

var UserDbInitInfo_INITFILEValue: string
var UserDbInitInfo_INITFILESet = false
var UserDbInitInfo_INITFILEFailed = false
proc INITFILE*(t: typedesc[UserDbInitInfo]): string =
    if not UserDbInitInfo_INITFILESet:
        UserDbInitInfo_INITFILESet = true
        try:
            UserDbInitInfo_INITFILEValue = "userdbinitdata.dat"
        except JException:
            UserDbInitInfo_INITFILEFailed = true
            raise
    elif UserDbInitInfo_INITFILEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserDbInitInfo")
    UserDbInitInfo_INITFILEValue



proc initUserDbInitInfo*(this: UserDbInitInfo) =
        initDbInitInfo(this, UserDbInitInfo.INITFILE, true)

proc newUserDbInitInfo*(): UserDbInitInfo =
    result = jnewNamed(UserDbInitInfo(), "org.allbinary.business.init.db.UserDbInitInfo")
    initUserDbInitInfo(result)

proc initUserDbInitInfo*(this: UserDbInitInfo, read: bool) =
        initDbInitInfo(this, UserDbInitInfo.INITFILE, read)

proc newUserDbInitInfo*(read: bool): UserDbInitInfo =
    result = jnewNamed(UserDbInitInfo(), "org.allbinary.business.init.db.UserDbInitInfo")
    initUserDbInitInfo(result, read)

when declared(newUserDbInitInfoHook0):
    newUserDbInitInfoHook0 = proc (): DbInitInfo = newUserDbInitInfo()

when declared(newUserDbInitInfoHook1):
    newUserDbInitInfoHook1 = proc (read: bool): DbInitInfo = newUserDbInitInfo(read)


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
# package org.allbinary.business.user

{.warning[UnusedImport]: off.}
import allbinary_java

type
    UsersData* = ref object of JObject

proc newUsersData*(): UsersData
proc initUsersData*(this: UsersData)

var UsersData_NAMEValue: string
var UsersData_NAMESet = false
var UsersData_NAMEFailed = false
proc NAME*(t: typedesc[UsersData]): string =
    if not UsersData_NAMESet:
        UsersData_NAMESet = true
        try:
            UsersData_NAMEValue = "USERS_NAME"
        except JException:
            UsersData_NAMEFailed = true
            raise
    elif UsersData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UsersData")
    UsersData_NAMEValue



proc initUsersData*(this: UsersData) =
        discard
        discard

proc newUsersData*(): UsersData =
    result = jnewNamed(UsersData(), "org.allbinary.business.user.UsersData")
    initUsersData(result)


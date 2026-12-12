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
# package org.allbinary.business.user.role

{.warning[UnusedImport]: off.}
import allbinary_java

type
    UserRoleData* = ref object of JObject

proc newUserRoleData*(): UserRoleData
proc initUserRoleData*(this: UserRoleData)

var UserRoleData_NAMEValue: string
var UserRoleData_NAMESet = false
var UserRoleData_NAMEFailed = false
proc NAME*(t: typedesc[UserRoleData]): string =
    if not UserRoleData_NAMESet:
        UserRoleData_NAMESet = true
        try:
            UserRoleData_NAMEValue = "ROLE"
        except JException:
            UserRoleData_NAMEFailed = true
            raise
    elif UserRoleData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserRoleData")
    UserRoleData_NAMEValue



proc initUserRoleData*(this: UserRoleData) =
        discard
        discard

proc newUserRoleData*(): UserRoleData =
    result = jnewNamed(UserRoleData(), "org.allbinary.business.user.role.UserRoleData")
    initUserRoleData(result)


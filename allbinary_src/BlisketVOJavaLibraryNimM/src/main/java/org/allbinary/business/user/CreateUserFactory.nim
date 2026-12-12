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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule

type
    CreateUserFactory* = ref object of JObject

proc newCreateUserFactory*(): CreateUserFactory
proc initCreateUserFactory*(this: CreateUserFactory)
proc getInstance*(t: typedesc[CreateUserFactory], hashMap: HashMap): UserInterface {.discardable.}

import org/allbinary/business/user/role/UserRole as UserRoleModule
export UserRoleModule
import org/allbinary/business/user/role/UserRoleB as UserRoleBModule
export UserRoleBModule
import org/allbinary/business/user/role/UserRoleData as UserRoleDataModule
export UserRoleDataModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule


proc initCreateUserFactory*(this: CreateUserFactory) =
        discard
        discard

proc newCreateUserFactory*(): CreateUserFactory =
    result = jnewNamed(CreateUserFactory(), "org.allbinary.business.user.CreateUserFactory")
    initCreateUserFactory(result)

proc getInstance*(t: typedesc[CreateUserFactory], hashMap: HashMap): UserInterface {.discardable.} =
        if (not jIsNil(hashMap)):
            var roleString: string = jCastString(hashMap.get(UserRoleData.NAME.toString()))
            if (not StringValidationUtil.getInstance().isEmpty(roleString)):
                var role: UserRole = UserRoleB.getRole(roleString)
                return role.getUserFactory().getInstance(hashMap)
            else:
                raise newJException("Exception", "No Role Specified")
        else:
            raise newJException("Exception", "Null HashMap")

when defined(jStaticCheck):
    proc jStaticCheckCreateUserFactory() {.used.} =
        discard CreateUserFactory.getInstance(default(HashMap))



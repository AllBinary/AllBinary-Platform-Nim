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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/role/UserRole as UserRoleModule
export UserRoleModule
import org/allbinary/business/user/role/BasicUserRole as BasicUserRoleModule
export BasicUserRoleModule

type
    UserRoleB* = ref object of UserRole

proc newUserRoleB*(aBasicUserRole: BasicUserRole, aUserFactoryInterface: UserFactoryInterface): UserRoleB
proc initUserRoleB*(this: UserRoleB, aBasicUserRole: BasicUserRole, aUserFactoryInterface: UserFactoryInterface)
proc getRole*(t: typedesc[UserRoleB], role: string): UserRole {.discardable.}
proc getAll*(t: typedesc[UserRoleB]): BasicArrayList {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/business/user/role/UserRoleFactory as UserRoleFactoryModule
export UserRoleFactoryModule

var UserRoleB_roleVectorValue: BasicArrayList
var UserRoleB_roleVectorSet = false
var UserRoleB_roleVectorFailed = false
proc roleVector*(t: typedesc[UserRoleB]): BasicArrayList =
    if not UserRoleB_roleVectorSet:
        UserRoleB_roleVectorSet = true
        try:
            UserRoleB_roleVectorValue = newBasicArrayListD()
        except JException:
            UserRoleB_roleVectorFailed = true
            raise
    elif UserRoleB_roleVectorFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserRoleB")
    UserRoleB_roleVectorValue
proc `roleVector=`*(t: typedesc[UserRoleB], value: BasicArrayList) =
    UserRoleB_roleVectorSet = true
    UserRoleB_roleVectorValue = value


proc initUserRoleB*(this: UserRoleB, aBasicUserRole: BasicUserRole, aUserFactoryInterface: UserFactoryInterface) =
        initUserRole(this, aBasicUserRole, aUserFactoryInterface)
        UserRoleB.roleVector.add(this)

proc newUserRoleB*(aBasicUserRole: BasicUserRole, aUserFactoryInterface: UserFactoryInterface): UserRoleB =
    result = jnewNamed(UserRoleB(), "org.allbinary.business.user.role.UserRoleB")
    initUserRoleB(result, aBasicUserRole, aUserFactoryInterface)

proc getRole*(t: typedesc[UserRoleB], role: string): UserRole {.discardable.} =
        UserRoleFactory.getInstance()
        if (not StringValidationUtil.getInstance().isEmpty(role)):
            let roleVector: BasicArrayList = UserRoleB.getAll()
            let size: int32 = roleVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var userRole: UserRole = UserRole(JObject(roleVector.get(index)))
                    if jCompareTo(role, userRole.toString()) == 0:
                        return userRole
        raise newJException("Exception", jstr("Unable to get role - Unknown Role = ") & jstr(role))

proc getAll*(t: typedesc[UserRoleB]): BasicArrayList {.discardable.} =
        UserRoleFactory.getInstance()
        return UserRoleB.roleVector

when defined(jStaticCheck):
    proc jStaticCheckUserRoleB() {.used.} =
        discard UserRoleB.getRole(default(string))
        discard UserRoleB.getAll()
        discard UserRoleB.roleVector


when defined(jClinits):
    proc jclinitUserRoleB*() =
        discard UserRoleB.roleVector


when declared(newUserRoleBHook2):
    newUserRoleBHook2 = proc (aBasicUserRole: BasicUserRole, aUserFactoryInterface: UserFactoryInterface): UserRole = newUserRoleB(aBasicUserRole, aUserFactoryInterface)


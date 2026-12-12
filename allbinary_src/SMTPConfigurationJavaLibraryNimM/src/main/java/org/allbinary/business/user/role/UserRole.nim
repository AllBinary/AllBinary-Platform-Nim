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
import java/io/Serializable as SerializableModule
export SerializableModule
import org/allbinary/business/user/UserFactoryInterface as UserFactoryInterfaceModule
export UserFactoryInterfaceModule
import org/allbinary/business/user/role/BasicUserRole as BasicUserRoleModule
export BasicUserRoleModule

type
    UserRole* = ref object of Serializable
        basicUserRole*: BasicUserRole
        userFactoryInterface*: UserFactoryInterface

proc newUserRole*(aBasicUserRole: BasicUserRole, aUserFactoryInterface: UserFactoryInterface): UserRole
proc initUserRole*(this: UserRole, aBasicUserRole: BasicUserRole, aUserFactoryInterface: UserFactoryInterface)
method toString*(this: UserRole): string {.discardable.}
method getBasicUserRole*(this: UserRole): BasicUserRole {.discardable.}
method getUserFactory*(this: UserRole): UserFactoryInterface {.discardable.}
method getSessionTimeout*(this: UserRole): int64 {.discardable.}
method getSessionInactivityTimeout*(this: UserRole): int64 {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsUserRole(this: UserRole) =
    
    
    discard

proc initUserRole*(this: UserRole, aBasicUserRole: BasicUserRole, aUserFactoryInterface: UserFactoryInterface) =
        this.initFieldsUserRole()
        this.basicUserRole = aBasicUserRole
        this.userFactoryInterface = aUserFactoryInterface

proc newUserRole*(aBasicUserRole: BasicUserRole, aUserFactoryInterface: UserFactoryInterface): UserRole =
    result = jnewNamed(UserRole(), "org.allbinary.business.user.role.UserRole")
    initUserRole(result, aBasicUserRole, aUserFactoryInterface)

method toString*(this: UserRole): string {.discardable.} =
        return this.basicUserRole.toString()

method getBasicUserRole*(this: UserRole): BasicUserRole {.discardable.} =
        return this.basicUserRole

method getUserFactory*(this: UserRole): UserFactoryInterface {.discardable.} =
        return this.userFactoryInterface

method getSessionTimeout*(this: UserRole): int64 {.discardable.} =
        return this.basicUserRole.getSessionTimeout()

method getSessionInactivityTimeout*(this: UserRole): int64 {.discardable.} =
        return this.basicUserRole.getSessionInactivityTimeout()


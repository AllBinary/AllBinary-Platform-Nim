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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule
import org/allbinary/business/user/role/UserRole as UserRoleModule
export UserRoleModule
import org/allbinary/data/tables/BasicDataTableInterface as BasicDataTableInterfaceModule
export BasicDataTableInterfaceModule

type
    UserEntityInterface* = ref object of BasicDataTableInterface

proc newUserEntityInterface*(): UserEntityInterface = UserEntityInterface()



method getAdministrators*(this: UserEntityInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getAdministrators")

method getStoreManagers*(this: UserEntityInterface, storeFrontInterface: StoreFrontInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStoreManagers")

method getCustomers*(this: UserEntityInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCustomers")

method getUsersWithRole*(this: UserEntityInterface, userRole: UserRole): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUsersWithRole")

method getUsers*(this: UserEntityInterface, storeFrontInterface: StoreFrontInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUsers")

method getUser*(this: UserEntityInterface, userName: string): UserInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUser")

method login*(this: UserEntityInterface, userName: string, password: string): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "login")

method deleteWhere*(this: UserEntityInterface, key: string, value: string) {.base.} =
        raise newJException("AbstractMethodError", "deleteWhere")

method insert*(this: UserEntityInterface, values: BasicArrayList) {.base.} =
        raise newJException("AbstractMethodError", "insert")

method update*(this: UserEntityInterface, userName: string, updatedValues: HashMap) {.base.} =
        raise newJException("AbstractMethodError", "update")


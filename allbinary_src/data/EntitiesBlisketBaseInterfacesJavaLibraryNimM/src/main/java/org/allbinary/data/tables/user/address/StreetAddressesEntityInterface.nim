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
# package org.allbinary.data.tables.user.address

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/data/tables/BasicDataTableInterface as BasicDataTableInterfaceModule
export BasicDataTableInterfaceModule

type
    StreetAddressesEntityInterface* = ref object of BasicDataTableInterface

proc newStreetAddressesEntityInterface*(): StreetAddressesEntityInterface = StreetAddressesEntityInterface()



method remove*(this: StreetAddressesEntityInterface, index: int32) {.base.} =
        raise newJException("AbstractMethodError", "remove")

method add*(this: StreetAddressesEntityInterface, address: StreetAddress) {.base.} =
        raise newJException("AbstractMethodError", "add")

method update*(this: StreetAddressesEntityInterface, address: StreetAddress) {.base.} =
        raise newJException("AbstractMethodError", "update")

method getLastId*(this: StreetAddressesEntityInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLastId")

method getDefault*(this: StreetAddressesEntityInterface): StreetAddress {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDefault")

method setDefault*(this: StreetAddressesEntityInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setDefault")


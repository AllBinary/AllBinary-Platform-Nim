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
# package org.allbinary.data.tables.user.address.shipping

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tables/user/address/StreetAddressesEntity as StreetAddressesEntityModule
export StreetAddressesEntityModule

type
    ShippingAddressesEntity* = ref object of StreetAddressesEntity
        TABLENAME*: string

proc newShippingAddressesEntity*(userName: string): ShippingAddressesEntity
proc initShippingAddressesEntity*(this: ShippingAddressesEntity, userName: string)



# Java field initializers run after the base initializer
proc initFieldsShippingAddressesEntity(this: ShippingAddressesEntity) =
    this.TABLENAME = "shipping"
    discard

proc initShippingAddressesEntity*(this: ShippingAddressesEntity, userName: string) =
        initStreetAddressesEntity(this, userName)
        this.initFieldsShippingAddressesEntity()
        this.setTableName(this.TABLENAME)

proc newShippingAddressesEntity*(userName: string): ShippingAddressesEntity =
    result = jnewNamed(ShippingAddressesEntity(), "org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity")
    initShippingAddressesEntity(result, userName)

when declared(newShippingAddressesEntityHook1):
    newShippingAddressesEntityHook1 = proc (userName: string): StreetAddressesEntity = newShippingAddressesEntity(userName)


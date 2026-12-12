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
# package org.allbinary.data.tables.user.address.billing

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tables/user/address/StreetAddressesEntity as StreetAddressesEntityModule
export StreetAddressesEntityModule

type
    BillingAddressesEntity* = ref object of StreetAddressesEntity
        TABLENAME*: string

proc newBillingAddressesEntity*(userName: string): BillingAddressesEntity
proc initBillingAddressesEntity*(this: BillingAddressesEntity, userName: string)



# Java field initializers run after the base initializer
proc initFieldsBillingAddressesEntity(this: BillingAddressesEntity) =
    this.TABLENAME = "billing"
    discard

proc initBillingAddressesEntity*(this: BillingAddressesEntity, userName: string) =
        initStreetAddressesEntity(this, userName)
        this.initFieldsBillingAddressesEntity()
        this.setTableName(this.TABLENAME)

proc newBillingAddressesEntity*(userName: string): BillingAddressesEntity =
    result = jnewNamed(BillingAddressesEntity(), "org.allbinary.data.tables.user.address.billing.BillingAddressesEntity")
    initBillingAddressesEntity(result, userName)

when declared(newBillingAddressesEntityHook1):
    newBillingAddressesEntityHook1 = proc (userName: string): StreetAddressesEntity = newBillingAddressesEntity(userName)


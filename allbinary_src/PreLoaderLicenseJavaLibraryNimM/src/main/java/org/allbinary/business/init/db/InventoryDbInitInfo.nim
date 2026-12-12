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
    InventoryDbInitInfo* = ref object of DbInitInfo

proc newInventoryDbInitInfo*(): InventoryDbInitInfo
proc newInventoryDbInitInfo*(read: bool): InventoryDbInitInfo
proc initInventoryDbInitInfo*(this: InventoryDbInitInfo)
proc initInventoryDbInitInfo*(this: InventoryDbInitInfo, read: bool)

var InventoryDbInitInfo_INITFILEValue: string
var InventoryDbInitInfo_INITFILESet = false
var InventoryDbInitInfo_INITFILEFailed = false
proc INITFILE*(t: typedesc[InventoryDbInitInfo]): string =
    if not InventoryDbInitInfo_INITFILESet:
        InventoryDbInitInfo_INITFILESet = true
        try:
            InventoryDbInitInfo_INITFILEValue = "inventorydbinitdata.dat"
        except JException:
            InventoryDbInitInfo_INITFILEFailed = true
            raise
    elif InventoryDbInitInfo_INITFILEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InventoryDbInitInfo")
    InventoryDbInitInfo_INITFILEValue



proc initInventoryDbInitInfo*(this: InventoryDbInitInfo) =
        initDbInitInfo(this, InventoryDbInitInfo.INITFILE, true)

proc newInventoryDbInitInfo*(): InventoryDbInitInfo =
    result = jnewNamed(InventoryDbInitInfo(), "org.allbinary.business.init.db.InventoryDbInitInfo")
    initInventoryDbInitInfo(result)

proc initInventoryDbInitInfo*(this: InventoryDbInitInfo, read: bool) =
        initDbInitInfo(this, InventoryDbInitInfo.INITFILE, read)

proc newInventoryDbInitInfo*(read: bool): InventoryDbInitInfo =
    result = jnewNamed(InventoryDbInitInfo(), "org.allbinary.business.init.db.InventoryDbInitInfo")
    initInventoryDbInitInfo(result, read)

when declared(newInventoryDbInitInfoHook0):
    newInventoryDbInitInfoHook0 = proc (): DbInitInfo = newInventoryDbInitInfo()

when declared(newInventoryDbInitInfoHook1):
    newInventoryDbInitInfoHook1 = proc (read: bool): DbInitInfo = newInventoryDbInitInfo(read)


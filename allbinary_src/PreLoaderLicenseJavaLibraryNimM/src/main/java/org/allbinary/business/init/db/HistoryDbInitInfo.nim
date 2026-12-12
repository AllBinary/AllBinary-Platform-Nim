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
    HistoryDbInitInfo* = ref object of DbInitInfo

proc newHistoryDbInitInfo*(): HistoryDbInitInfo
proc newHistoryDbInitInfo*(read: bool): HistoryDbInitInfo
proc initHistoryDbInitInfo*(this: HistoryDbInitInfo)
proc initHistoryDbInitInfo*(this: HistoryDbInitInfo, read: bool)

var HistoryDbInitInfo_INITFILEValue: string
var HistoryDbInitInfo_INITFILESet = false
var HistoryDbInitInfo_INITFILEFailed = false
proc INITFILE*(t: typedesc[HistoryDbInitInfo]): string =
    if not HistoryDbInitInfo_INITFILESet:
        HistoryDbInitInfo_INITFILESet = true
        try:
            HistoryDbInitInfo_INITFILEValue = "historydbinitdata.dat"
        except JException:
            HistoryDbInitInfo_INITFILEFailed = true
            raise
    elif HistoryDbInitInfo_INITFILEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class HistoryDbInitInfo")
    HistoryDbInitInfo_INITFILEValue



proc initHistoryDbInitInfo*(this: HistoryDbInitInfo) =
        initDbInitInfo(this, HistoryDbInitInfo.INITFILE, true)

proc newHistoryDbInitInfo*(): HistoryDbInitInfo =
    result = jnewNamed(HistoryDbInitInfo(), "org.allbinary.business.init.db.HistoryDbInitInfo")
    initHistoryDbInitInfo(result)

proc initHistoryDbInitInfo*(this: HistoryDbInitInfo, read: bool) =
        initDbInitInfo(this, HistoryDbInitInfo.INITFILE, read)

proc newHistoryDbInitInfo*(read: bool): HistoryDbInitInfo =
    result = jnewNamed(HistoryDbInitInfo(), "org.allbinary.business.init.db.HistoryDbInitInfo")
    initHistoryDbInitInfo(result, read)

when declared(newHistoryDbInitInfoHook0):
    newHistoryDbInitInfoHook0 = proc (): DbInitInfo = newHistoryDbInitInfo()

when declared(newHistoryDbInitInfoHook1):
    newHistoryDbInitInfoHook1 = proc (read: bool): DbInitInfo = newHistoryDbInitInfo(read)


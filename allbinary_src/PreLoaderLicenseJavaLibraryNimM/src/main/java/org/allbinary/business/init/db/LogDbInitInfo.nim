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
    LogDbInitInfo* = ref object of DbInitInfo

proc newLogDbInitInfo*(): LogDbInitInfo
proc newLogDbInitInfo*(read: bool): LogDbInitInfo
proc initLogDbInitInfo*(this: LogDbInitInfo)
proc initLogDbInitInfo*(this: LogDbInitInfo, read: bool)

var LogDbInitInfo_INITFILEValue: string
var LogDbInitInfo_INITFILESet = false
var LogDbInitInfo_INITFILEFailed = false
proc INITFILE*(t: typedesc[LogDbInitInfo]): string =
    if not LogDbInitInfo_INITFILESet:
        LogDbInitInfo_INITFILESet = true
        try:
            LogDbInitInfo_INITFILEValue = "logdbinitdata.dat"
        except JException:
            LogDbInitInfo_INITFILEFailed = true
            raise
    elif LogDbInitInfo_INITFILEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LogDbInitInfo")
    LogDbInitInfo_INITFILEValue



proc initLogDbInitInfo*(this: LogDbInitInfo) =
        initDbInitInfo(this, LogDbInitInfo.INITFILE, true)

proc newLogDbInitInfo*(): LogDbInitInfo =
    result = jnewNamed(LogDbInitInfo(), "org.allbinary.business.init.db.LogDbInitInfo")
    initLogDbInitInfo(result)

proc initLogDbInitInfo*(this: LogDbInitInfo, read: bool) =
        initDbInitInfo(this, LogDbInitInfo.INITFILE, read)

proc newLogDbInitInfo*(read: bool): LogDbInitInfo =
    result = jnewNamed(LogDbInitInfo(), "org.allbinary.business.init.db.LogDbInitInfo")
    initLogDbInitInfo(result, read)

when declared(newLogDbInitInfoHook0):
    newLogDbInitInfoHook0 = proc (): DbInitInfo = newLogDbInitInfo()

when declared(newLogDbInitInfoHook1):
    newLogDbInitInfoHook1 = proc (read: bool): DbInitInfo = newLogDbInitInfo(read)


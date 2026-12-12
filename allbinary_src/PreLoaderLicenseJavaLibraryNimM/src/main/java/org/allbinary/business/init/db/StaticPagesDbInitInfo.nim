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
    StaticPagesDbInitInfo* = ref object of DbInitInfo

proc newStaticPagesDbInitInfo*(): StaticPagesDbInitInfo
proc newStaticPagesDbInitInfo*(read: bool): StaticPagesDbInitInfo
proc initStaticPagesDbInitInfo*(this: StaticPagesDbInitInfo)
proc initStaticPagesDbInitInfo*(this: StaticPagesDbInitInfo, read: bool)

var StaticPagesDbInitInfo_INITFILEValue: string
var StaticPagesDbInitInfo_INITFILESet = false
var StaticPagesDbInitInfo_INITFILEFailed = false
proc INITFILE*(t: typedesc[StaticPagesDbInitInfo]): string =
    if not StaticPagesDbInitInfo_INITFILESet:
        StaticPagesDbInitInfo_INITFILESet = true
        try:
            StaticPagesDbInitInfo_INITFILEValue = "staticpagesbinitdata.dat"
        except JException:
            StaticPagesDbInitInfo_INITFILEFailed = true
            raise
    elif StaticPagesDbInitInfo_INITFILEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StaticPagesDbInitInfo")
    StaticPagesDbInitInfo_INITFILEValue



proc initStaticPagesDbInitInfo*(this: StaticPagesDbInitInfo) =
        initDbInitInfo(this, StaticPagesDbInitInfo.INITFILE, true)

proc newStaticPagesDbInitInfo*(): StaticPagesDbInitInfo =
    result = jnewNamed(StaticPagesDbInitInfo(), "org.allbinary.business.init.db.StaticPagesDbInitInfo")
    initStaticPagesDbInitInfo(result)

proc initStaticPagesDbInitInfo*(this: StaticPagesDbInitInfo, read: bool) =
        initDbInitInfo(this, StaticPagesDbInitInfo.INITFILE, read)

proc newStaticPagesDbInitInfo*(read: bool): StaticPagesDbInitInfo =
    result = jnewNamed(StaticPagesDbInitInfo(), "org.allbinary.business.init.db.StaticPagesDbInitInfo")
    initStaticPagesDbInitInfo(result, read)

when declared(newStaticPagesDbInitInfoHook0):
    newStaticPagesDbInitInfoHook0 = proc (): DbInitInfo = newStaticPagesDbInitInfo()

when declared(newStaticPagesDbInitInfoHook1):
    newStaticPagesDbInitInfoHook1 = proc (read: bool): DbInitInfo = newStaticPagesDbInitInfo(read)


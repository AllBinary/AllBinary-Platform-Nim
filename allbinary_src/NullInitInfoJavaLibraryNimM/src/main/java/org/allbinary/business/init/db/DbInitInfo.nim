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
import org/allbinary/business/init/db/DbConnectionInfo as DbConnectionInfoModule
export DbConnectionInfoModule

#import org.allbinary.logic.communication.log.config.type.LogConfigTypes;
type
    DbInitInfo* = ref object of DbConnectionInfo

proc newDbInitInfo*(initFileName: string, read: bool): DbInitInfo
proc initDbInitInfo*(this: DbInitInfo, initFileName: string, read: bool)
method getUrl*(this: DbInitInfo): string {.discardable.}
method write*(this: DbInitInfo) {.base.}
method load*(this: DbInitInfo) {.base.}
method setHasRead*(this: DbInitInfo, value: bool) {.base.}

import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule


proc initDbInitInfo*(this: DbInitInfo, initFileName: string, read: bool) =
        initDbConnectionInfo(this)

proc newDbInitInfo*(initFileName: string, read: bool): DbInitInfo =
    result = jnewNamed(DbInitInfo(), "org.allbinary.business.init.db.DbInitInfo")
    initDbInitInfo(result, initFileName, read)

method getUrl*(this: DbInitInfo): string {.discardable.} =
        var url: string = procCall(DbConnectionInfo(this).getUrl())
        PreLogUtil.put(jstr("Url: ") & jstr(url), this, "getUrl")
        return url

method write*(this: DbInitInfo) {.base.} =
        discard

method load*(this: DbInitInfo) {.base.} =
        discard

method setHasRead*(this: DbInitInfo, value: bool) {.base.} =
        discard

when declared(newDbInitInfoHook2):
    newDbInitInfoHook2 = proc (initFileName: string, read: bool): DbConnectionInfo = newDbInitInfo(initFileName, read)


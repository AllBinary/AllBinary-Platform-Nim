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
# package org.allbinary.logic.communication.sql

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/init/db/DbConnectionInfo as DbConnectionInfoModule
export DbConnectionInfoModule
import org/allbinary/logic/communication/sql/AbSqlBasic as AbSqlBasicModule
export AbSqlBasicModule

type
    AbSqlTablePresentation* = ref object of AbSqlBasic

proc newAbSqlTablePresentation*(databaseConnectionInfoInterface: DbConnectionInfo): AbSqlTablePresentation
proc initAbSqlTablePresentation*(this: AbSqlTablePresentation, databaseConnectionInfoInterface: DbConnectionInfo)



proc initAbSqlTablePresentation*(this: AbSqlTablePresentation, databaseConnectionInfoInterface: DbConnectionInfo) =
        initAbSqlBasic(this, databaseConnectionInfoInterface)

proc newAbSqlTablePresentation*(databaseConnectionInfoInterface: DbConnectionInfo): AbSqlTablePresentation =
    result = jnewNamed(AbSqlTablePresentation(), "org.allbinary.logic.communication.sql.AbSqlTablePresentation")
    initAbSqlTablePresentation(result, databaseConnectionInfoInterface)

when declared(newAbSqlTablePresentationHook1):
    newAbSqlTablePresentationHook1 = proc (databaseConnectionInfoInterface: DbConnectionInfo): AbSqlBasic = newAbSqlTablePresentation(databaseConnectionInfoInterface)


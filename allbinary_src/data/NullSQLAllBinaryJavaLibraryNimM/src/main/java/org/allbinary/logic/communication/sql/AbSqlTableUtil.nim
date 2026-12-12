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
import org/allbinary/business/installer/Portion as PortionModule
export PortionModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/sql/SqlStrings as SqlStringsModule
export SqlStringsModule
import org/allbinary/logic/communication/sql/AbSqlTable as AbSqlTableModule
export AbSqlTableModule

type
    AbSqlTableUtil* = ref object of JObject
        TABLE_LABEL*: string
        stringUtil*: StringUtil
        commonStrings*: CommonStrings
        commonSeps*: CommonSeps
        sqlStrings*: SqlStrings

proc newAbSqlTableUtil*(): AbSqlTableUtil
proc getInstance*(t: typedesc[AbSqlTableUtil]): AbSqlTableUtil {.discardable.}
method backupTable*(this: AbSqlTableUtil, abSqlTable: AbSqlTable): string {.base, discardable.}
method restoreTable*(this: AbSqlTableUtil, abSqlTable: AbSqlTable, portion: Portion): string {.base, discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule

var AbSqlTableUtil_instanceValue: AbSqlTableUtil
var AbSqlTableUtil_instanceSet = false
var AbSqlTableUtil_instanceFailed = false
proc instance*(t: typedesc[AbSqlTableUtil]): AbSqlTableUtil =
    if not AbSqlTableUtil_instanceSet:
        AbSqlTableUtil_instanceSet = true
        try:
            AbSqlTableUtil_instanceValue = newAbSqlTableUtil()
        except JException:
            AbSqlTableUtil_instanceFailed = true
            raise
    elif AbSqlTableUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbSqlTableUtil")
    AbSqlTableUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAbSqlTableUtil(this: AbSqlTableUtil) =
    this.TABLE_LABEL = "Table: "
    this.stringUtil = StringUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.commonSeps = CommonSeps.getInstance()
    this.sqlStrings = SqlStrings.getInstance()
    discard

proc initAbSqlTableUtil*(this: AbSqlTableUtil) =
    this.initFieldsAbSqlTableUtil()

proc newAbSqlTableUtil*(): AbSqlTableUtil =
    result = jnewNamed(AbSqlTableUtil(), "org.allbinary.logic.communication.sql.AbSqlTableUtil")
    initAbSqlTableUtil(result)

proc getInstance*(t: typedesc[AbSqlTableUtil]): AbSqlTableUtil {.discardable.} =
        return AbSqlTableUtil.instance

method backupTable*(this: AbSqlTableUtil, abSqlTable: AbSqlTable): string {.base, discardable.} =
        let tableName: string = abSqlTable.getTableName()
        return jstr(jstr(this.TABLE_LABEL) & jstr(tableName)) & jstr(" Backup Failed")

method restoreTable*(this: AbSqlTableUtil, abSqlTable: AbSqlTable, portion: Portion): string {.base, discardable.} =
        let tableName: string = abSqlTable.getTableName()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.TABLE_LABEL)
        stringBuffer.append(tableName)
        stringBuffer.append(" Restoration Failed")
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckAbSqlTableUtil() {.used.} =
        discard AbSqlTableUtil.getInstance()
        discard AbSqlTableUtil.instance


when defined(jClinits):
    proc jclinitAbSqlTableUtil*() =
        discard AbSqlTableUtil.instance



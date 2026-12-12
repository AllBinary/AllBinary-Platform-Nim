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
# package org.allbinary.business.installer

{.warning[UnusedImport]: off.}
import allbinary_java

type
    InitializerData* = ref object of JObject
        DBUSER*: string
        DBPASSWORD*: string
        ADMINJDBCDRIVER*: string
        ADMINSCHEMA*: string
        ADMINSERVER*: string
        ADMINPORT*: string
        CUSTOMERJDBCDRIVER*: string
        CUSTOMERNAME*: string
        CUSTOMERUSERNAME*: string
        CUSTOMERPASSWORD*: string
        CUSTOMERSCHEMA*: string
        CUSTOMERSERVER*: string
        CUSTOMERPORT*: string
        HISTORYJDBCDRIVER*: string
        HISTORYNAME*: string
        HISTORYUSERNAME*: string
        HISTORYPASSWORD*: string
        HISTORYSCHEMA*: string
        HISTORYSERVER*: string
        HISTORYPORT*: string
        LOGJDBCDRIVER*: string
        LOGNAME*: string
        LOGUSERNAME*: string
        LOGPASSWORD*: string
        LOGSCHEMA*: string
        LOGSERVER*: string
        LOGPORT*: string
        INVENTORYJDBCDRIVER*: string
        INVENTORYNAME*: string
        INVENTORYUSERNAME*: string
        INVENTORYPASSWORD*: string
        INVENTORYSCHEMA*: string
        INVENTORYSERVER*: string
        INVENTORYPORT*: string
        STATICPAGESJDBCDRIVER*: string
        STATICPAGESNAME*: string
        STATICPAGESUSERNAME*: string
        STATICPAGESPASSWORD*: string
        STATICPAGESSCHEMA*: string
        STATICPAGESSERVER*: string
        STATICPAGESPORT*: string

proc newInitializerData*(): InitializerData
proc getInstance*(t: typedesc[InitializerData]): InitializerData {.discardable.}
method getJdbcDriverSolutionInfo*(this: InitializerData): string {.base, discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule

var InitializerData_instanceValue: InitializerData
var InitializerData_instanceSet = false
var InitializerData_instanceFailed = false
proc instance*(t: typedesc[InitializerData]): InitializerData =
    if not InitializerData_instanceSet:
        InitializerData_instanceSet = true
        try:
            InitializerData_instanceValue = newInitializerData()
        except JException:
            InitializerData_instanceFailed = true
            raise
    elif InitializerData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InitializerData")
    InitializerData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsInitializerData(this: InitializerData) =
    this.DBUSER = "DBUSER"
    this.DBPASSWORD = "DBPASSWORD"
    this.ADMINJDBCDRIVER = "ADMIN_JDBCDRIVER"
    this.ADMINSCHEMA = "ADMINSCHEMA"
    this.ADMINSERVER = "ADMINSERVER"
    this.ADMINPORT = "ADMINPORT"
    this.CUSTOMERJDBCDRIVER = "CUSTOMER_JDBCDRIVER"
    this.CUSTOMERNAME = "CUSTOMERNAME"
    this.CUSTOMERUSERNAME = "CUSTOMERUSERNAME"
    this.CUSTOMERPASSWORD = "CUSTOMERPASSWORD"
    this.CUSTOMERSCHEMA = "CUSTOMERSCHEMA"
    this.CUSTOMERSERVER = "CUSTOMERSERVER"
    this.CUSTOMERPORT = "CUSTOMERPORT"
    this.HISTORYJDBCDRIVER = "HISTORY_JDBCDRIVER"
    this.HISTORYNAME = "HISTORYNAME"
    this.HISTORYUSERNAME = "HISTORYUSERNAME"
    this.HISTORYPASSWORD = "HISTORYPASSWORD"
    this.HISTORYSCHEMA = "HISTORYSCHEMA"
    this.HISTORYSERVER = "HISTORYSERVER"
    this.HISTORYPORT = "HISTORYPORT"
    this.LOGJDBCDRIVER = "LOG_JDBCDRIVER"
    this.LOGNAME = "LOGNAME"
    this.LOGUSERNAME = "LOGUSERNAME"
    this.LOGPASSWORD = "LOGPASSWORD"
    this.LOGSCHEMA = "LOGSCHEMA"
    this.LOGSERVER = "LOGSERVER"
    this.LOGPORT = "LOGPORT"
    this.INVENTORYJDBCDRIVER = "INVENTORY_JDBCDRIVER"
    this.INVENTORYNAME = "INVENTORYNAME"
    this.INVENTORYUSERNAME = "INVENTORYUSERNAME"
    this.INVENTORYPASSWORD = "INVENTORYPASSWORD"
    this.INVENTORYSCHEMA = "INVENTORYSCHEMA"
    this.INVENTORYSERVER = "INVENTORYSERVER"
    this.INVENTORYPORT = "INVENTORYPORT"
    this.STATICPAGESJDBCDRIVER = "STATICPAGES_JDBCDRIVER"
    this.STATICPAGESNAME = "STATICPAGESNAME"
    this.STATICPAGESUSERNAME = "STATICPAGESUSERNAME"
    this.STATICPAGESPASSWORD = "STATICPAGESPASSWORD"
    this.STATICPAGESSCHEMA = "STATICPAGESSCHEMA"
    this.STATICPAGESSERVER = "STATICPAGESSERVER"
    this.STATICPAGESPORT = "STATICPAGESPORT"
    discard

proc initInitializerData*(this: InitializerData) =
    this.initFieldsInitializerData()

proc newInitializerData*(): InitializerData =
    result = jnewNamed(InitializerData(), "org.allbinary.business.installer.InitializerData")
    initInitializerData(result)

proc getInstance*(t: typedesc[InitializerData]): InitializerData {.discardable.} =
        return InitializerData.instance

method getJdbcDriverSolutionInfo*(this: InitializerData): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>")
        stringBuffer.append("1. A JDBC driver you specified is not in your classpath.<br/>")
        stringBuffer.append("Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>")
        stringBuffer.append("Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>")
        stringBuffer.append("Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>")
        stringBuffer.append("2. The JDBC driver you specified does not exit.<br/>")
        stringBuffer.append("Solution: Get a JDBC driver. <br/>")
        stringBuffer.append("3. The JDBC driver you specified is not valid.<br/>")
        stringBuffer.append("Solution: Use a valid JDBC driver.<p/>")
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckInitializerData() {.used.} =
        discard InitializerData.getInstance()
        discard InitializerData.instance


when defined(jClinits):
    proc jclinitInitializerData*() =
        discard InitializerData.instance



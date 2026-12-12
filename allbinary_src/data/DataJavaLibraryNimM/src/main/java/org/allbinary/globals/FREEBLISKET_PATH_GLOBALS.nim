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
# package org.allbinary.globals

{.warning[UnusedImport]: off.}
import allbinary_java

type
    FREEBLISKET_PATH_GLOBALS* = ref object of JObject
        INSTALLPATH*: string
        XSLPATH*: string
        TEMPLATEPATH*: string
        STYLEPATH*: string
        THEMEPATH*: string
        DBINITPATH*: string
        LINEDATAPATH*: string
        CONFIGURATIONPATH*: string
        USERCONFIGURATIONPATH*: string
        CONTEXTCONFIGURATIONPATH*: string
        LICENSEERRORPAGE*: string
        ERRORPAGE*: string

proc newFREEBLISKET_PATH_GLOBALS*(): FREEBLISKET_PATH_GLOBALS
proc initFREEBLISKET_PATH_GLOBALS*(this: FREEBLISKET_PATH_GLOBALS)
proc getInstance*(t: typedesc[FREEBLISKET_PATH_GLOBALS]): FREEBLISKET_PATH_GLOBALS {.discardable.}

import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/globals/PATH_GLOBALS as PATH_GLOBALSModule
export PATH_GLOBALSModule

var FREEBLISKET_PATH_GLOBALS_instanceValue: FREEBLISKET_PATH_GLOBALS
var FREEBLISKET_PATH_GLOBALS_instanceSet = false
var FREEBLISKET_PATH_GLOBALS_instanceFailed = false
proc instance*(t: typedesc[FREEBLISKET_PATH_GLOBALS]): FREEBLISKET_PATH_GLOBALS =
    if not FREEBLISKET_PATH_GLOBALS_instanceSet:
        FREEBLISKET_PATH_GLOBALS_instanceSet = true
        try:
            FREEBLISKET_PATH_GLOBALS_instanceValue = newFREEBLISKET_PATH_GLOBALS()
        except JException:
            FREEBLISKET_PATH_GLOBALS_instanceFailed = true
            raise
    elif FREEBLISKET_PATH_GLOBALS_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FREEBLISKET_PATH_GLOBALS")
    FREEBLISKET_PATH_GLOBALS_instanceValue


# Java field initializers run after the base initializer
proc initFieldsFREEBLISKET_PATH_GLOBALS(this: FREEBLISKET_PATH_GLOBALS) =
    
    
    this.TEMPLATEPATH = jstr("template") & jstr(AbPathData.getInstance().SEPARATOR)
    this.STYLEPATH = jstr(jstr(this.TEMPLATEPATH) & jstr("style")) & jstr(AbPathData.getInstance().SEPARATOR)
    this.THEMEPATH = jstr(jstr(this.STYLEPATH) & jstr("theme")) & jstr(AbPathData.getInstance().SEPARATOR)
    this.DBINITPATH = jstr(jstr(PATH_GLOBALS.getInstance().INIT_PATH) & jstr("db")) & jstr(AbPathData.getInstance().SEPARATOR)
    this.LINEDATAPATH = jstr(jstr(PATH_GLOBALS.getInstance().INIT_PATH) & jstr("lineData")) & jstr(AbPathData.getInstance().SEPARATOR)
    
    
    
    this.LICENSEERRORPAGE = "LicensingError.jsp"
    this.ERRORPAGE = "Error.jsp"
    discard

proc getInstance*(t: typedesc[FREEBLISKET_PATH_GLOBALS]): FREEBLISKET_PATH_GLOBALS {.discardable.} =
        return FREEBLISKET_PATH_GLOBALS.instance

proc initFREEBLISKET_PATH_GLOBALS*(this: FREEBLISKET_PATH_GLOBALS) =
        this.initFieldsFREEBLISKET_PATH_GLOBALS()
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("install")
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        this.INSTALLPATH = stringBuffer.toString()
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(PATH_GLOBALS.getInstance().INIT_PATH)
        stringBuffer.append("views")
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        this.XSLPATH = stringBuffer.toString()
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(this.XSLPATH)
        stringBuffer.append("configuration")
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        this.CONFIGURATIONPATH = stringBuffer.toString()
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(this.CONFIGURATIONPATH)
        stringBuffer.append("user")
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        this.USERCONFIGURATIONPATH = stringBuffer.toString()
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(this.CONFIGURATIONPATH)
        stringBuffer.append("context")
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        this.CONTEXTCONFIGURATIONPATH = stringBuffer.toString()
        stringBuffer.delete(0, stringBuffer.length())

proc newFREEBLISKET_PATH_GLOBALS*(): FREEBLISKET_PATH_GLOBALS =
    result = jnewNamed(FREEBLISKET_PATH_GLOBALS(), "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS")
    initFREEBLISKET_PATH_GLOBALS(result)

when defined(jStaticCheck):
    proc jStaticCheckFREEBLISKET_PATH_GLOBALS() {.used.} =
        discard FREEBLISKET_PATH_GLOBALS.getInstance()
        discard FREEBLISKET_PATH_GLOBALS.instance


when defined(jClinits):
    proc jclinitFREEBLISKET_PATH_GLOBALS*() =
        discard FREEBLISKET_PATH_GLOBALS.instance



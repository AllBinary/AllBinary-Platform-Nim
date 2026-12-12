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
# package org.allbinary.logic.system.security.licensing

{.warning[UnusedImport]: off.}
import allbinary_java

type
    LicensingException* = ref object of JException

proc newLicensingException*(): LicensingException
proc newLicensingException*(msg: string): LicensingException
proc initLicensingException*(this: LicensingException)
proc initLicensingException*(this: LicensingException, msg: string)

var LicensingException_serialVersionUIDValue: int64
var LicensingException_serialVersionUIDSet = false
var LicensingException_serialVersionUIDFailed = false
proc serialVersionUID*(t: typedesc[LicensingException]): int64 =
    if not LicensingException_serialVersionUIDSet:
        LicensingException_serialVersionUIDSet = true
        try:
            LicensingException_serialVersionUIDValue = 1'i64
        except JException:
            LicensingException_serialVersionUIDFailed = true
            raise
    elif LicensingException_serialVersionUIDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LicensingException")
    LicensingException_serialVersionUIDValue



proc initLicensingException*(this: LicensingException) =
        when declared(initException): initException(this)
        discard
        discard

proc newLicensingException*(): LicensingException =
    result = jnewNamed(LicensingException(), "org.allbinary.logic.system.security.licensing.LicensingException")
    initLicensingException(result)

proc initLicensingException*(this: LicensingException, msg: string) =
        initJException(this, msg)

proc newLicensingException*(msg: string): LicensingException =
    result = jnewNamed(LicensingException(), "org.allbinary.logic.system.security.licensing.LicensingException")
    initLicensingException(result, msg)

when declared(newLicensingExceptionHook0):
    newLicensingExceptionHook0 = proc (): JException = newLicensingException()

when declared(newLicensingExceptionHook1):
    newLicensingExceptionHook1 = proc (msg: string): JException = newLicensingException(msg)


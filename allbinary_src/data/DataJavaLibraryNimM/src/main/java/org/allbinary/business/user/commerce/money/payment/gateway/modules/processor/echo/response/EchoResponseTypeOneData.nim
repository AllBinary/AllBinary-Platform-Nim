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
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response

{.warning[UnusedImport]: off.}
import allbinary_java

type
    EchoResponseTypeOneData* = ref object of JObject

proc newEchoResponseTypeOneData*(): EchoResponseTypeOneData
proc initEchoResponseTypeOneData*(this: EchoResponseTypeOneData)

var EchoResponseTypeOneData_NAMEValue: string
var EchoResponseTypeOneData_NAMESet = false
var EchoResponseTypeOneData_NAMEFailed = false
proc NAME*(t: typedesc[EchoResponseTypeOneData]): string =
    if not EchoResponseTypeOneData_NAMESet:
        EchoResponseTypeOneData_NAMESet = true
        try:
            EchoResponseTypeOneData_NAMEValue = "ECHOTYPE1"
        except JException:
            EchoResponseTypeOneData_NAMEFailed = true
            raise
    elif EchoResponseTypeOneData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoResponseTypeOneData")
    EchoResponseTypeOneData_NAMEValue
proc `NAME=`*(t: typedesc[EchoResponseTypeOneData], value: string) =
    EchoResponseTypeOneData_NAMESet = true
    EchoResponseTypeOneData_NAMEValue = value



proc initEchoResponseTypeOneData*(this: EchoResponseTypeOneData) =
        discard
        discard

proc newEchoResponseTypeOneData*(): EchoResponseTypeOneData =
    result = jnewNamed(EchoResponseTypeOneData(), "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response.EchoResponseTypeOneData")
    initEchoResponseTypeOneData(result)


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
    EchoResponseTypeThreeData* = ref object of JObject

proc newEchoResponseTypeThreeData*(): EchoResponseTypeThreeData
proc initEchoResponseTypeThreeData*(this: EchoResponseTypeThreeData)

var EchoResponseTypeThreeData_NAMEValue: string
var EchoResponseTypeThreeData_NAMESet = false
var EchoResponseTypeThreeData_NAMEFailed = false
proc NAME*(t: typedesc[EchoResponseTypeThreeData]): string =
    if not EchoResponseTypeThreeData_NAMESet:
        EchoResponseTypeThreeData_NAMESet = true
        try:
            EchoResponseTypeThreeData_NAMEValue = "ECHOTYPE3"
        except JException:
            EchoResponseTypeThreeData_NAMEFailed = true
            raise
    elif EchoResponseTypeThreeData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoResponseTypeThreeData")
    EchoResponseTypeThreeData_NAMEValue
proc `NAME=`*(t: typedesc[EchoResponseTypeThreeData], value: string) =
    EchoResponseTypeThreeData_NAMESet = true
    EchoResponseTypeThreeData_NAMEValue = value



proc initEchoResponseTypeThreeData*(this: EchoResponseTypeThreeData) =
        discard
        discard

proc newEchoResponseTypeThreeData*(): EchoResponseTypeThreeData =
    result = jnewNamed(EchoResponseTypeThreeData(), "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response.EchoResponseTypeThreeData")
    initEchoResponseTypeThreeData(result)


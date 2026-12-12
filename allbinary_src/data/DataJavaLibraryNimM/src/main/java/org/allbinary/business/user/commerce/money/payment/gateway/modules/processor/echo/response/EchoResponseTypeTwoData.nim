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
    EchoResponseTypeTwoData* = ref object of JObject

proc newEchoResponseTypeTwoData*(): EchoResponseTypeTwoData
proc initEchoResponseTypeTwoData*(this: EchoResponseTypeTwoData)

var EchoResponseTypeTwoData_NAMEValue: string
var EchoResponseTypeTwoData_NAMESet = false
var EchoResponseTypeTwoData_NAMEFailed = false
proc NAME*(t: typedesc[EchoResponseTypeTwoData]): string =
    if not EchoResponseTypeTwoData_NAMESet:
        EchoResponseTypeTwoData_NAMESet = true
        try:
            EchoResponseTypeTwoData_NAMEValue = "ECHOTYPE2"
        except JException:
            EchoResponseTypeTwoData_NAMEFailed = true
            raise
    elif EchoResponseTypeTwoData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoResponseTypeTwoData")
    EchoResponseTypeTwoData_NAMEValue
proc `NAME=`*(t: typedesc[EchoResponseTypeTwoData], value: string) =
    EchoResponseTypeTwoData_NAMESet = true
    EchoResponseTypeTwoData_NAMEValue = value



proc initEchoResponseTypeTwoData*(this: EchoResponseTypeTwoData) =
        discard
        discard

proc newEchoResponseTypeTwoData*(): EchoResponseTypeTwoData =
    result = jnewNamed(EchoResponseTypeTwoData(), "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response.EchoResponseTypeTwoData")
    initEchoResponseTypeTwoData(result)


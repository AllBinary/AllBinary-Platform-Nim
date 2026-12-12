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
# package org.allbinary.data.generator

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/generator/UniqueIdGenerator as UniqueIdGeneratorModule
export UniqueIdGeneratorModule

type
    PaymentGatewayIdGenerator* = ref object of UniqueIdGenerator
        IDFILE*: string

proc newPaymentGatewayIdGenerator*(): PaymentGatewayIdGenerator
proc initPaymentGatewayIdGenerator*(this: PaymentGatewayIdGenerator)

import org/allbinary/globals/PATH_GLOBALS as PATH_GLOBALSModule
export PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsPaymentGatewayIdGenerator(this: PaymentGatewayIdGenerator) =
    this.IDFILE = "paymentgatewayId"
    discard

proc initPaymentGatewayIdGenerator*(this: PaymentGatewayIdGenerator) =
        initUniqueIdGenerator(this)
        this.initFieldsPaymentGatewayIdGenerator()
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(URLGLOBALS.getMainPath())
        stringBuffer.append(PATH_GLOBALS.getInstance().INIT_PATH)
        stringBuffer.append(this.IDFILE)
        stringBuffer.append(UniqueIdGenerator.EXT)
        jSuperStatement(procCall(UniqueIdGenerator(this).setFile(stringBuffer.toString(), this.IDFILE)))

proc newPaymentGatewayIdGenerator*(): PaymentGatewayIdGenerator =
    result = jnewNamed(PaymentGatewayIdGenerator(), "org.allbinary.data.generator.PaymentGatewayIdGenerator")
    initPaymentGatewayIdGenerator(result)

when declared(newPaymentGatewayIdGeneratorHook0):
    newPaymentGatewayIdGeneratorHook0 = proc (): UniqueIdGenerator = newPaymentGatewayIdGenerator()


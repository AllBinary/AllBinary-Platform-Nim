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
    OrderItemIdGenerator* = ref object of UniqueIdGenerator
        IDFILE*: string

proc newOrderItemIdGenerator*(): OrderItemIdGenerator
proc initOrderItemIdGenerator*(this: OrderItemIdGenerator)

import org/allbinary/globals/PATH_GLOBALS as PATH_GLOBALSModule
export PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsOrderItemIdGenerator(this: OrderItemIdGenerator) =
    this.IDFILE = "orderitemId.unq"
    discard

proc initOrderItemIdGenerator*(this: OrderItemIdGenerator) =
        initUniqueIdGenerator(this)
        this.initFieldsOrderItemIdGenerator()
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(URLGLOBALS.getMainPath())
        stringBuffer.append(PATH_GLOBALS.getInstance().INIT_PATH)
        stringBuffer.append(this.IDFILE)
        stringBuffer.append(UniqueIdGenerator.EXT)
        jSuperStatement(procCall(UniqueIdGenerator(this).setFile(stringBuffer.toString(), this.IDFILE)))

proc newOrderItemIdGenerator*(): OrderItemIdGenerator =
    result = jnewNamed(OrderItemIdGenerator(), "org.allbinary.data.generator.OrderItemIdGenerator")
    initOrderItemIdGenerator(result)

when declared(newOrderItemIdGeneratorHook0):
    newOrderItemIdGeneratorHook0 = proc (): UniqueIdGenerator = newOrderItemIdGenerator()


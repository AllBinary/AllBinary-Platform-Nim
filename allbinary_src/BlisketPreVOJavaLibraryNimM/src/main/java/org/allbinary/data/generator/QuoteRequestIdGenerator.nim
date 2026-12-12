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
    QuoteRequestIdGenerator* = ref object of UniqueIdGenerator
        IDFILE*: string

proc newQuoteRequestIdGenerator*(): QuoteRequestIdGenerator
proc initQuoteRequestIdGenerator*(this: QuoteRequestIdGenerator)

import org/allbinary/globals/PATH_GLOBALS as PATH_GLOBALSModule
export PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsQuoteRequestIdGenerator(this: QuoteRequestIdGenerator) =
    this.IDFILE = "quoterequestId"
    discard

proc initQuoteRequestIdGenerator*(this: QuoteRequestIdGenerator) =
        initUniqueIdGenerator(this)
        this.initFieldsQuoteRequestIdGenerator()
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(URLGLOBALS.getMainPath())
        stringBuffer.append(PATH_GLOBALS.getInstance().INIT_PATH)
        stringBuffer.append(this.IDFILE)
        stringBuffer.append(UniqueIdGenerator.EXT)
        jSuperStatement(procCall(UniqueIdGenerator(this).setFile(stringBuffer.toString(), this.IDFILE)))

proc newQuoteRequestIdGenerator*(): QuoteRequestIdGenerator =
    result = jnewNamed(QuoteRequestIdGenerator(), "org.allbinary.data.generator.QuoteRequestIdGenerator")
    initQuoteRequestIdGenerator(result)

when declared(newQuoteRequestIdGeneratorHook0):
    newQuoteRequestIdGeneratorHook0 = proc (): UniqueIdGenerator = newQuoteRequestIdGenerator()


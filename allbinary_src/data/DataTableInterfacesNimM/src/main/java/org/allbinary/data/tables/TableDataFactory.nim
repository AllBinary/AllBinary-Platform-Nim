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
# package org.allbinary.data.tables

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule

type
    TableDataFactory* = ref object of JObject
        INTEGER_MAX_VALUE_STRING*: string
        ZERO_STRING*: string

proc newTableDataFactory*(): TableDataFactory
proc getInstance*(t: typedesc[TableDataFactory]): TableDataFactory {.discardable.}

import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule

var TableDataFactory_instanceValue: TableDataFactory
var TableDataFactory_instanceSet = false
var TableDataFactory_instanceFailed = false
proc instance*(t: typedesc[TableDataFactory]): TableDataFactory =
    if not TableDataFactory_instanceSet:
        TableDataFactory_instanceSet = true
        try:
            TableDataFactory_instanceValue = newTableDataFactory()
        except JException:
            TableDataFactory_instanceFailed = true
            raise
    elif TableDataFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TableDataFactory")
    TableDataFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTableDataFactory(this: TableDataFactory) =
    this.INTEGER_MAX_VALUE_STRING = jstr(Integer.MAX_VALUE)
    this.ZERO_STRING = CommonPhoneStrings.getInstance().ZERO
    discard

proc initTableDataFactory*(this: TableDataFactory) =
    this.initFieldsTableDataFactory()

proc newTableDataFactory*(): TableDataFactory =
    result = jnewNamed(TableDataFactory(), "org.allbinary.data.tables.TableDataFactory")
    initTableDataFactory(result)

proc getInstance*(t: typedesc[TableDataFactory]): TableDataFactory {.discardable.} =
        return TableDataFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckTableDataFactory() {.used.} =
        discard TableDataFactory.getInstance()
        discard TableDataFactory.instance


when defined(jClinits):
    proc jclinitTableDataFactory*() =
        discard TableDataFactory.instance



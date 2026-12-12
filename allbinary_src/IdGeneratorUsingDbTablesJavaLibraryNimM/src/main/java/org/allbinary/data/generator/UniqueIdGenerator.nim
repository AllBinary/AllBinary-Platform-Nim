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
import java/lang/Long as LongModule
export LongModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import org/allbinary/data/tables/generator/IdGeneratorEntity as IdGeneratorEntityModule
export IdGeneratorEntityModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/generator/IdGeneratorInterface as IdGeneratorInterfaceModule
export IdGeneratorInterfaceModule

type
    UniqueIdGenerator* = ref object of IdGeneratorInterface
        logUtil*: LogUtil
        idGeneratorEntity*: IdGeneratorEntity
        name*: string

proc newUniqueIdGenerator*(): UniqueIdGenerator
proc initUniqueIdGenerator*(this: UniqueIdGenerator)
method initialize*(this: UniqueIdGenerator, value: int32) {.base.}
method setFile*(this: UniqueIdGenerator, filePathName: string, name: string) {.base.}
method getNext*(this: UniqueIdGenerator): string {.discardable.}

var UniqueIdGenerator_EXTValue: string
var UniqueIdGenerator_EXTSet = false
var UniqueIdGenerator_EXTFailed = false
proc EXT*(t: typedesc[UniqueIdGenerator]): string =
    if not UniqueIdGenerator_EXTSet:
        UniqueIdGenerator_EXTSet = true
        try:
            UniqueIdGenerator_EXTValue = ".unq"
        except JException:
            UniqueIdGenerator_EXTFailed = true
            raise
    elif UniqueIdGenerator_EXTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UniqueIdGenerator")
    UniqueIdGenerator_EXTValue

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/data/tables/generator/IdGeneratorEntityFactory as IdGeneratorEntityFactoryModule
export IdGeneratorEntityFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsUniqueIdGenerator(this: UniqueIdGenerator) =
    this.logUtil = LogUtil.getInstance()
    
    this.name = ""
    discard

proc initUniqueIdGenerator*(this: UniqueIdGenerator) =
        this.initFieldsUniqueIdGenerator()
        this.idGeneratorEntity = IdGeneratorEntity(JObject(IdGeneratorEntityFactory.getInstance()))

proc newUniqueIdGenerator*(): UniqueIdGenerator =
    result = jnewNamed(UniqueIdGenerator(), "org.allbinary.data.generator.UniqueIdGenerator")
    initUniqueIdGenerator(result)

method initialize*(this: UniqueIdGenerator, value: int32) {.base.} =
        try:
            var vector: BasicArrayList = newBasicArrayListD()
            vector.add(this.name)
            vector.add(jValueOfLong(value).toString())
            this.idGeneratorEntity.insert(vector)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, "initialize", e)

method setFile*(this: UniqueIdGenerator, filePathName: string, name: string) {.base.} =
        this.name = name

method getNext*(this: UniqueIdGenerator): string {.discardable.} =
        try:
            var idLong: int64 = jUnboxLong(this.idGeneratorEntity.get(this.name))
            var newValue: int64 = jUnboxLong(jValueOfLong(idLong.longValue() +% 1))
            this.idGeneratorEntity.update(this.name, newValue)
            return idLong.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, "getNext", e)
            return "Error"


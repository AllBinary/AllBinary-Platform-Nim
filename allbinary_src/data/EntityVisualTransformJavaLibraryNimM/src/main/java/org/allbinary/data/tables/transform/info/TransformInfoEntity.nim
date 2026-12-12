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
# package org.allbinary.data.tables.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoFactoryInterface as TransformInfoFactoryInterfaceModule
export TransformInfoFactoryInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigAndManipulatorFactoryBase as TransformInfoObjectConfigAndManipulatorFactoryBaseModule
export TransformInfoObjectConfigAndManipulatorFactoryBaseModule
import org/allbinary/logic/visual/transform/info/objectConfig/generator/TransformInfoObjectConfigGeneratorFactoryInterface as TransformInfoObjectConfigGeneratorFactoryInterfaceModule
export TransformInfoObjectConfigGeneratorFactoryInterfaceModule
import org/allbinary/data/tables/transform/info/TransformInfoEntityInterface as TransformInfoEntityInterfaceModule
export TransformInfoEntityInterfaceModule

type
    TransformInfoEntity* = ref object of AbSqlBean
        logUtilOfTransformInfoEntity*: LogUtil
        tableNameOfTransformInfoEntity*: string
        abeClientInformation*: AbeClientInformationInterface
        transformInfoFactoryInterface*: TransformInfoFactoryInterface
        transformInfoObjectConfigAndManipulatorFactoryInterface*: TransformInfoObjectConfigAndManipulatorFactoryBase
        transformInfoObjectConfigGeneratorFactoryInterface*: TransformInfoObjectConfigGeneratorFactoryInterface

converter jAsTransformInfoEntityInterface*(value: TransformInfoEntity): TransformInfoEntityInterface = cast[TransformInfoEntityInterface](value)
converter jAsBasicDataTableInterface*(value: TransformInfoEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newTransformInfoEntity*(transformInfoObjectConfigGeneratorFactoryInterface: TransformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface: TransformInfoObjectConfigAndManipulatorFactoryBase, transformInfoFactoryInterface: TransformInfoFactoryInterface): TransformInfoEntity
proc initTransformInfoEntity*(this: TransformInfoEntity, transformInfoObjectConfigGeneratorFactoryInterface: TransformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface: TransformInfoObjectConfigAndManipulatorFactoryBase, transformInfoFactoryInterface: TransformInfoFactoryInterface)
method insert*(this: TransformInfoEntity, values: BasicArrayList)
method delete*(this: TransformInfoEntity, value: string) {.base.}
method get*(this: TransformInfoEntity, name: string, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoInterface {.base, discardable.}
method getObjectConfigs*(this: TransformInfoEntity, storeName: string): BasicArrayList {.base, discardable.}
method getNames*(this: TransformInfoEntity, storeName: string): BasicArrayList {.base, discardable.}
method createTableStatement*(this: TransformInfoEntity): string {.base, discardable.}
method createTable*(this: TransformInfoEntity): string {.base, discardable.}
method update*(this: TransformInfoEntity, updatedValues: HashMap) {.base.}
method dropTable*(this: TransformInfoEntity): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/UserDbInitInfo as UserDbInitInfoModule
export UserDbInitInfoModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/control/crypt/Encoder as EncoderModule
export EncoderModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsTransformInfoEntity(this: TransformInfoEntity) =
    this.logUtilOfTransformInfoEntity = LogUtil.getInstance()
    this.tableNameOfTransformInfoEntity = "transforminfo"
    this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    
    
    
    discard

proc initTransformInfoEntity*(this: TransformInfoEntity, transformInfoObjectConfigGeneratorFactoryInterface: TransformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface: TransformInfoObjectConfigAndManipulatorFactoryBase, transformInfoFactoryInterface: TransformInfoFactoryInterface) =
        initAbSqlBean(this, newUserDbInitInfo())
        this.initFieldsTransformInfoEntity()
        this.setTableName(this.tableNameOfTransformInfoEntity)
        this.transformInfoObjectConfigGeneratorFactoryInterface = transformInfoObjectConfigGeneratorFactoryInterface
        this.transformInfoObjectConfigAndManipulatorFactoryInterface = transformInfoObjectConfigAndManipulatorFactoryInterface
        this.transformInfoFactoryInterface = transformInfoFactoryInterface

proc newTransformInfoEntity*(transformInfoObjectConfigGeneratorFactoryInterface: TransformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface: TransformInfoObjectConfigAndManipulatorFactoryBase, transformInfoFactoryInterface: TransformInfoFactoryInterface): TransformInfoEntity =
    result = jnewNamed(TransformInfoEntity(), "org.allbinary.data.tables.transform.info.TransformInfoEntity")
    initTransformInfoEntity(result, transformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface, transformInfoFactoryInterface)

method insert*(this: TransformInfoEntity, values: BasicArrayList) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfTransformInfoEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfTransformInfoEntity.put(this.commonStrings.FAILURE, this, this.INSERT, e)

method delete*(this: TransformInfoEntity, value: string) {.base.} =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(TransformInfoData.getInstance().NAME, value)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfTransformInfoEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfTransformInfoEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

method get*(this: TransformInfoEntity, name: string, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoInterface {.base, discardable.} =
        var transformInfoData: TransformInfoData = TransformInfoData.getInstance()
        var keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
        keysAndValues.put(transformInfoData.NAME, name)
        var hashMap: HashMap = procCall(AbSqlBean(this).getRow(keysAndValues))
        if (not jIsNil(hashMap)):
            var anyType: JObject = hashMap.get(transformInfoData.OBJECTCONFIG)
            if (not jIsNil(anyType)):
                var string: string = jCastString(anyType)
                hashMap.put(transformInfoData.OBJECTCONFIG, jNewString(Encoder.decode(string)))
            var objectData: JObject = hashMap.get(transformInfoData.DATA)
            if (not jIsNil(objectData)):
                var string: string = jCastString(objectData)
                hashMap.put(transformInfoData.DATA, jNewString(Encoder.decode(string)))
            return this.transformInfoFactoryInterface.getInstance(hashMap, propertiesHashMap, pageContext)
        else:
            return nil

method getObjectConfigs*(this: TransformInfoEntity, storeName: string): BasicArrayList {.base, discardable.} =
        var objectConfigVector: BasicArrayList = newBasicArrayListD()
        var objectConfigColumnVector: BasicArrayList = this.getColumnWhere(TransformInfoData.getInstance().OBJECTCONFIG, StoreFrontData.getInstance().NAME, storeName)
        var size: int32 = objectConfigColumnVector.size()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var objectConfigString: string = jCastString(objectConfigColumnVector.get(i))
                objectConfigString = jNewString(Encoder.decode(objectConfigString))
                objectConfigVector.add(this.transformInfoObjectConfigAndManipulatorFactoryInterface.getInstance(this.abeClientInformation, TransformInfoInterface(JObject(this)), DomDocumentHelper.create(objectConfigString)))
        return objectConfigVector

method getNames*(this: TransformInfoEntity, storeName: string): BasicArrayList {.base, discardable.} =
        var viewNameVector: BasicArrayList = newBasicArrayListD()
        var columnVector: BasicArrayList = this.getColumnWhere(TransformInfoData.getInstance().NAME, StoreFrontData.getInstance().NAME, storeName)
        var size: int32 = columnVector.size()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var viewNameString: string = jCastString(columnVector.get(i))
                viewNameVector.add(viewNameString)
        return viewNameVector

method createTableStatement*(this: TransformInfoEntity): string {.base, discardable.} =
        var transformInfoData: TransformInfoData = TransformInfoData.getInstance()
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE)
        stringBuffer.append(this.tableNameOfTransformInfoEntity)
        stringBuffer.append(this.sqlStrings.START)
        stringBuffer.append(transformInfoData.NAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(StoreFrontData.getInstance().NAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(transformInfoData.OBJECTFILENAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(transformInfoData.OBJECT)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append(transformInfoData.OBJECTCONFIGFILENAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(transformInfoData.OBJECTCONFIG)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append(transformInfoData.TEMPLATEFILENAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(transformInfoData.TEMPLATE)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append(transformInfoData.DATAFILENAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(transformInfoData.DATA)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append(EntryData.getInstance().LASTMODIFIED)
        stringBuffer.append(EntryData.getInstance().TIMECREATED)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(this.sqlStrings.PRIMARY_KEY)
        stringBuffer.append(transformInfoData.NAME)
        stringBuffer.append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: TransformInfoEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method update*(this: TransformInfoEntity, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(TransformInfoData.getInstance().NAME, jCastString(updatedValues.get(TransformInfoData.getInstance().NAME)), updatedValues)))

method dropTable*(this: TransformInfoEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

when declared(newTransformInfoEntityHook3):
    newTransformInfoEntityHook3 = proc (transformInfoObjectConfigGeneratorFactoryInterface: TransformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface: TransformInfoObjectConfigAndManipulatorFactoryBase, transformInfoFactoryInterface: TransformInfoFactoryInterface): AbSqlBean = newTransformInfoEntity(transformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface, transformInfoFactoryInterface)


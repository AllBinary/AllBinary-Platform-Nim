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
# package org.allbinary.data.tables.workflow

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
import org/allbinary/logic/control/workflow/WorkFlowInterface as WorkFlowInterfaceModule
export WorkFlowInterfaceModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/data/tables/workflow/WorkFlowEntityInterface as WorkFlowEntityInterfaceModule
export WorkFlowEntityInterfaceModule

type
    WorkFlowEntity* = ref object of AbSqlBean
        logUtilOfWorkFlowEntity*: LogUtil
        abeClientInformation*: AbeClientInformationInterface
        tableNameOfWorkFlowEntity*: string
        METHOD_GET*: string
        METHOD_UPDATE*: string

converter jAsWorkFlowEntityInterface*(value: WorkFlowEntity): WorkFlowEntityInterface = cast[WorkFlowEntityInterface](value)
converter jAsBasicDataTableInterface*(value: WorkFlowEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newWorkFlowEntity*(): WorkFlowEntity
proc initWorkFlowEntity*(this: WorkFlowEntity)
method insert*(this: WorkFlowEntity, values: BasicArrayList)
method delete*(this: WorkFlowEntity, name: string, storeName: string) {.base.}
method get*(this: WorkFlowEntity, name: string, storeName: string): WorkFlowInterface {.base, discardable.}
method get*(this: WorkFlowEntity, storeName: string): BasicArrayList {.base, discardable.}
method update*(this: WorkFlowEntity, updatedValues: HashMap) {.base.}
method createTableStatement*(this: WorkFlowEntity): string {.base, discardable.}
method createTable*(this: WorkFlowEntity): string {.base, discardable.}
method dropTable*(this: WorkFlowEntity): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/DynamicObjectData as DynamicObjectDataModule
export DynamicObjectDataModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/UserDbInitInfo as UserDbInitInfoModule
export UserDbInitInfoModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/control/workflow/DbWorkFlowFactory as DbWorkFlowFactoryModule
export DbWorkFlowFactoryModule
import org/allbinary/logic/control/workflow/WorkFlowData as WorkFlowDataModule
export WorkFlowDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsWorkFlowEntity(this: WorkFlowEntity) =
    this.logUtilOfWorkFlowEntity = LogUtil.getInstance()
    this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    this.tableNameOfWorkFlowEntity = "workflows"
    this.METHOD_GET = "get()"
    this.METHOD_UPDATE = "update"
    discard

proc initWorkFlowEntity*(this: WorkFlowEntity) =
        initAbSqlBean(this, newUserDbInitInfo())
        this.initFieldsWorkFlowEntity()
        this.setTableName(this.tableNameOfWorkFlowEntity)

proc newWorkFlowEntity*(): WorkFlowEntity =
    result = jnewNamed(WorkFlowEntity(), "org.allbinary.data.tables.workflow.WorkFlowEntity")
    initWorkFlowEntity(result)

method insert*(this: WorkFlowEntity, values: BasicArrayList) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfWorkFlowEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfWorkFlowEntity.put(this.commonStrings.FAILURE, this, this.INSERT, e)

method delete*(this: WorkFlowEntity, name: string, storeName: string) {.base.} =
        try:
            let keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
            keysAndValues.put(WorkFlowData.getInstance().NAME, name)
            keysAndValues.put(StoreFrontData.getInstance().NAME, storeName)
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(keysAndValues)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfWorkFlowEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfWorkFlowEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

method get*(this: WorkFlowEntity, name: string, storeName: string): WorkFlowInterface {.base, discardable.} =
        try:
            let keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
            keysAndValues.put(WorkFlowData.getInstance().NAME, name)
            keysAndValues.put(StoreFrontData.getInstance().NAME, storeName)
            let hashMap: HashMap = procCall(AbSqlBean(this).getRow(keysAndValues))
            return WorkFlowInterface(JObject(DbWorkFlowFactory.getInstance().getInstance(this.abeClientInformation, hashMap)))
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    this.logUtilOfWorkFlowEntity.put(this.commonStrings.FAILURE, this, this.METHOD_GET, e)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    this.logUtilOfWorkFlowEntity.put(this.commonStrings.FAILURE, this, this.METHOD_GET, e)
                raise e

method get*(this: WorkFlowEntity, storeName: string): BasicArrayList {.base, discardable.} =
        try:
            var workFlowsVector: BasicArrayList = newBasicArrayListD()
            var keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
            keysAndValues.put(StoreFrontData.getInstance().NAME, storeName)
            var hashMapVector: BasicArrayList = procCall(AbSqlBean(this).getRows(keysAndValues))
            var size: int32 = hashMapVector.size()
            block:
                var i: int32 = 0
                while i < size:
                    defer: i = i +% 1
                    var workFlowHashMap: HashMap = HashMap(JObject(hashMapVector.get(i)))
                    if (not jIsNil(workFlowHashMap)):
                        workFlowsVector.add(DbWorkFlowFactory.getInstance().getInstance(this.abeClientInformation, workFlowHashMap))
            return workFlowsVector
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfWorkFlowEntity.put(this.commonStrings.FAILURE, this, this.METHOD_GET, e)
            return nil

method update*(this: WorkFlowEntity, updatedValues: HashMap) {.base.} =
        try:
            var wherekeysAndValues: HashMap = StdUtil.getInstance().createHashMap()
            wherekeysAndValues.put(WorkFlowData.getInstance().NAME, jCastString(updatedValues.get(WorkFlowData.getInstance().NAME)))
            wherekeysAndValues.put(StoreFrontData.getInstance().NAME, jCastString(updatedValues.get(StoreFrontData.getInstance().NAME)))
            jSuperStatement(procCall(AbSqlBean(this).updateWhere(wherekeysAndValues, updatedValues)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfWorkFlowEntity.put(this.commonStrings.FAILURE, this, this.METHOD_UPDATE, e)

method createTableStatement*(this: WorkFlowEntity): string {.base, discardable.} =
        let workFlowData: WorkFlowData = WorkFlowData.getInstance()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(this.tableNameOfWorkFlowEntity).append(this.sqlStrings.START).append(workFlowData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(StoreFrontData.getInstance().NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(DynamicObjectData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(workFlowData.DATA).append(this.sqlTypeStrings.BLOB_NOT_NULL).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(workFlowData.NAME).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: WorkFlowEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method dropTable*(this: WorkFlowEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

when declared(newWorkFlowEntityHook0):
    newWorkFlowEntityHook0 = proc (): AbSqlBean = newWorkFlowEntity()


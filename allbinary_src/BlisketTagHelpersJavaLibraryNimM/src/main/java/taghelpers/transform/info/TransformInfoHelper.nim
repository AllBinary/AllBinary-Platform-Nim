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
# package taghelpers.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import admin/taghelpers/BasicTable as BasicTableModule
export BasicTableModule
import org/allbinary/business/installer/Portion as PortionModule
export PortionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    TransformInfoHelper* = ref object of BasicTable
        logUtil*: LogUtil
        portion*: Portion

proc newTransformInfoHelper*(hashMap: HashMap, pageContext: PageContext): TransformInfoHelper
proc initTransformInfoHelper*(this: TransformInfoHelper, hashMap: HashMap, pageContext: PageContext)
method drop*(this: TransformInfoHelper): string {.discardable.}
method create*(this: TransformInfoHelper): string {.discardable.}
method restore*(this: TransformInfoHelper): string {.discardable.}
method backup*(this: TransformInfoHelper): string {.discardable.}

import org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder as TransformInfoEntityBuilderModule
export TransformInfoEntityBuilderModule
import org/allbinary/logic/communication/sql/AbSqlTableUtil as AbSqlTableUtilModule
export AbSqlTableUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsTransformInfoHelper(this: TransformInfoHelper) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initTransformInfoHelper*(this: TransformInfoHelper, hashMap: HashMap, pageContext: PageContext) =
        initBasicTable(this)
        this.initFieldsTransformInfoHelper()
        this.portion = newPortion(hashMap)

proc newTransformInfoHelper*(hashMap: HashMap, pageContext: PageContext): TransformInfoHelper =
    result = jnewNamed(TransformInfoHelper(), "taghelpers.transform.info.TransformInfoHelper")
    initTransformInfoHelper(result, hashMap, pageContext)

method drop*(this: TransformInfoHelper): string {.discardable.} =
        try:
            return TransformInfoEntityBuilder.getInstance().dropTable()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop view info table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method create*(this: TransformInfoHelper): string {.discardable.} =
        try:
            return TransformInfoEntityBuilder.getInstance().createTable()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create view info table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method restore*(this: TransformInfoHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(TransformInfoEntityBuilder.getInstance(), this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: TransformInfoHelper): string {.discardable.} =
        try:
            let success: string = "Backup Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(TransformInfoEntityBuilder.getInstance())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

when declared(newTransformInfoHelperHook2):
    newTransformInfoHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): BasicTable = newTransformInfoHelper(hashMap, pageContext)


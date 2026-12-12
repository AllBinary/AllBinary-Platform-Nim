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
import admin/taghelpers/ModifyTable as ModifyTableModule
export ModifyTableModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule

type
    TransformInfoRequestHelper* = ref object of ModifyTable
        logUtil*: LogUtil
        transformInfoInterface*: TransformInfoHttpInterface

proc newTransformInfoRequestHelper*(propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoRequestHelper
proc initTransformInfoRequestHelper*(this: TransformInfoRequestHelper, propertiesHashMap: HashMap, pageContext: PageContext)
method update*(this: TransformInfoRequestHelper): string {.discardable.}
method insert*(this: TransformInfoRequestHelper): string {.discardable.}
method delete*(this: TransformInfoRequestHelper): string {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder as TransformInfoEntityBuilderModule
export TransformInfoEntityBuilderModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpStoreNoManipulation as TransformInfoHttpStoreNoManipulationModule
export TransformInfoHttpStoreNoManipulationModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsTransformInfoRequestHelper(this: TransformInfoRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initTransformInfoRequestHelper*(this: TransformInfoRequestHelper, propertiesHashMap: HashMap, pageContext: PageContext) =
        initModifyTable(this)
        this.initFieldsTransformInfoRequestHelper()
        this.transformInfoInterface = newTransformInfoHttpStoreNoManipulation(propertiesHashMap, pageContext)

proc newTransformInfoRequestHelper*(propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoRequestHelper =
    result = jnewNamed(TransformInfoRequestHelper(), "taghelpers.transform.info.TransformInfoRequestHelper")
    initTransformInfoRequestHelper(result, propertiesHashMap, pageContext)

method update*(this: TransformInfoRequestHelper): string {.discardable.} =
        try:
            var success: string = "Updated Successfully"
            var hashMapData: HashMap = this.transformInfoInterface.toHashMap()
            TransformInfoEntityBuilder.getInstance().update(hashMapData)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to update storefronts table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

method insert*(this: TransformInfoRequestHelper): string {.discardable.} =
        try:
            var success: string = "Added TransformInfo Successfully"
            var values: BasicArrayList = this.transformInfoInterface.toVector()
            TransformInfoEntityBuilder.getInstance().insert(values)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "insert()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to add storefronts table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "insert()", e)
            return error

method delete*(this: TransformInfoRequestHelper): string {.discardable.} =
        try:
            var success: string = "Delete Successfully"
            TransformInfoEntityBuilder.getInstance().delete(jCastString(this.transformInfoInterface.getKey()))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "delete()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to delete storefronts table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e)
            return error

when declared(newTransformInfoRequestHelperHook2):
    newTransformInfoRequestHelperHook2 = proc (propertiesHashMap: HashMap, pageContext: PageContext): ModifyTable = newTransformInfoRequestHelper(propertiesHashMap, pageContext)


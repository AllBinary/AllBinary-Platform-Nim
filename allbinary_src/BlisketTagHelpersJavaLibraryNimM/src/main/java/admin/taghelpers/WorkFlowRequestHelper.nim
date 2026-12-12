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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/workflow/WorkFlowInterface as WorkFlowInterfaceModule
export WorkFlowInterfaceModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import admin/taghelpers/ModifyTable as ModifyTableModule
export ModifyTableModule

type
    WorkFlowRequestHelper* = ref object of ModifyTable
        logUtil*: LogUtil
        abeClientInformation*: AbeClientInformationInterface
        workFlowInterface*: WorkFlowInterface

proc newWorkFlowRequestHelper*(hashMap: HashMap, pageContext: PageContext): WorkFlowRequestHelper
proc initWorkFlowRequestHelper*(this: WorkFlowRequestHelper, hashMap: HashMap, pageContext: PageContext)
method delete*(this: WorkFlowRequestHelper): string {.discardable.}
method insert*(this: WorkFlowRequestHelper): string {.discardable.}
method update*(this: WorkFlowRequestHelper): string {.discardable.}

import org/allbinary/data/tables/workflow/WorkFlowEntityFactory as WorkFlowEntityFactoryModule
export WorkFlowEntityFactoryModule
import org/allbinary/logic/control/workflow/NewWorkFlowFactory as NewWorkFlowFactoryModule
export NewWorkFlowFactoryModule
import org/allbinary/logic/control/workflow/WorkFlowData as WorkFlowDataModule
export WorkFlowDataModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsWorkFlowRequestHelper(this: WorkFlowRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    
    discard

proc initWorkFlowRequestHelper*(this: WorkFlowRequestHelper, hashMap: HashMap, pageContext: PageContext) =
        initModifyTable(this)
        this.initFieldsWorkFlowRequestHelper()
        this.workFlowInterface = NewWorkFlowFactory.getInstance().getInstance(this.abeClientInformation, hashMap, pageContext)

proc newWorkFlowRequestHelper*(hashMap: HashMap, pageContext: PageContext): WorkFlowRequestHelper =
    result = jnewNamed(WorkFlowRequestHelper(), "admin.taghelpers.WorkFlowRequestHelper")
    initWorkFlowRequestHelper(result, hashMap, pageContext)

method delete*(this: WorkFlowRequestHelper): string {.discardable.} =
        try:
            let stringUtil: StringUtil = StringUtil.getInstance()
            WorkFlowEntityFactory.getInstance().create2().delete(this.workFlowInterface.getName(), stringUtil.EMPTY_STRING)
            var success: string = jstr(jstr(jstr(jstr("Successfully Removed the workflow with ") & jstr(WorkFlowData.getInstance().NAME)) & jstr("= ")) & jstr(this.workFlowInterface.getName())) & jstr(" from ")
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "delete()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            try:
                var error: string = jstr(jstr(jstr(jstr("Failed to remove workflow with ") & jstr(WorkFlowData.getInstance().NAME)) & jstr("= ")) & jstr(this.workFlowInterface.getName())) & jstr(" from ")
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e)
                raise newJException("Exception", e)
            except CatchableError as jcaught:
                let e2 = jToException(jcaught)
                var error: string = "Failed to get data from workflowinterface to set error string"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e2)
                return error

method insert*(this: WorkFlowRequestHelper): string {.discardable.} =
        try:
            var success: string = "New User Successfully added to the Users Table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "add()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to add User"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "add()", e)
            return error

method update*(this: WorkFlowRequestHelper): string {.discardable.} =
        try:
            var success: string = "Updated WorkFlow Successfully"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to update WorkFlow"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

when declared(newWorkFlowRequestHelperHook2):
    newWorkFlowRequestHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): ModifyTable = newWorkFlowRequestHelper(hashMap, pageContext)


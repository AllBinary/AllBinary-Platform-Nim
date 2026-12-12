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
# package taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashMap as HashMapModule
export HashMapModule
import admin/taghelpers/TagHelper as TagHelperModule
export TagHelperModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/workflow/StoreWorkFlowInterface as StoreWorkFlowInterfaceModule
export StoreWorkFlowInterfaceModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule

type
    StoreTagWorkFlowHelper* = ref object of TagHelper
        logUtil*: LogUtil
        abeClientInformation*: AbeClientInformationInterface
        storeWorkFlowInterface*: StoreWorkFlowInterface

proc newStoreTagWorkFlowHelper*(hashMap: HashMap, pageContext: PageContext): StoreTagWorkFlowHelper
proc initStoreTagWorkFlowHelper*(this: StoreTagWorkFlowHelper, hashMap: HashMap, pageContext: PageContext)
method process*(this: StoreTagWorkFlowHelper): int32 {.base, discardable.}

import org/allbinary/logic/control/workflow/StoreTagWorkFlowFactory as StoreTagWorkFlowFactoryModule
export StoreTagWorkFlowFactoryModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsStoreTagWorkFlowHelper(this: StoreTagWorkFlowHelper) =
    this.logUtil = LogUtil.getInstance()
    this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    
    discard

proc initStoreTagWorkFlowHelper*(this: StoreTagWorkFlowHelper, hashMap: HashMap, pageContext: PageContext) =
        initTagHelper(this)
        this.initFieldsStoreTagWorkFlowHelper()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
            this.logUtil.putF(jstr("Properties: ") & jstr(hashMap.toString()), this, "StoreTagWorkFlowHelper()")
        this.storeWorkFlowInterface = StoreTagWorkFlowFactory.getInstance().getInstance(this.abeClientInformation, hashMap, pageContext)

proc newStoreTagWorkFlowHelper*(hashMap: HashMap, pageContext: PageContext): StoreTagWorkFlowHelper =
    result = jnewNamed(StoreTagWorkFlowHelper(), "taghelpers.StoreTagWorkFlowHelper")
    initStoreTagWorkFlowHelper(result, hashMap, pageContext)

method process*(this: StoreTagWorkFlowHelper): int32 {.base, discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                this.logUtil.putF("Process", this, this.commonStrings.PROCESS)
            return this.storeWorkFlowInterface.process()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to process workflow: "
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newStoreTagWorkFlowHelperHook2):
    newStoreTagWorkFlowHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): TagHelper = newStoreTagWorkFlowHelper(hashMap, pageContext)


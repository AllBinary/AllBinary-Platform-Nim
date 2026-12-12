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
# package workflows.template.data

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/ValidationComponentInterface as ValidationComponentInterfaceModule
export ValidationComponentInterfaceModule
import org/allbinary/logic/control/workflow/WorkFlowInterface as WorkFlowInterfaceModule
export WorkFlowInterfaceModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    BasicWorkFlow* = ref object of WorkFlowInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        abeClientInformation*: AbeClientInformationInterface
        validationDomNodeInterface*: ValidationComponentInterface
        propertiesHashMap*: HashMap
        pageContext*: PageContext

proc newBasicWorkFlow*(propertiesHashMap: HashMap, pageContext: PageContext): BasicWorkFlow
proc initBasicWorkFlow*(this: BasicWorkFlow, propertiesHashMap: HashMap, pageContext: PageContext)
method getName*(this: BasicWorkFlow): string {.discardable.}
method getPropertiesHashMap*(this: BasicWorkFlow): HashMap {.base, discardable.}
method getPageContext*(this: BasicWorkFlow): PageContext {.base, discardable.}
method process*(this: BasicWorkFlow): int32 {.discardable.}

import org/allbinary/logic/control/workflow/WorkFlowData as WorkFlowDataModule
export WorkFlowDataModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/logic/visual/transform/TransformFactory as TransformFactoryModule
export TransformFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicWorkFlow(this: BasicWorkFlow) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    
    
    
    discard

proc initBasicWorkFlow*(this: BasicWorkFlow, propertiesHashMap: HashMap, pageContext: PageContext) =
        this.initFieldsBasicWorkFlow()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().WORKFLOW):
            this.logUtil.putF(jstr("Properties: ") & jstr(propertiesHashMap.toString()), this, "BasicWorkFlow()")
        this.propertiesHashMap = propertiesHashMap
        this.pageContext = pageContext
        this.validationDomNodeInterface = ValidationComponentInterface(JObject(TransformFactory.getInstance().getInstance(this.abeClientInformation, propertiesHashMap, pageContext)))

proc newBasicWorkFlow*(propertiesHashMap: HashMap, pageContext: PageContext): BasicWorkFlow =
    result = jnewNamed(BasicWorkFlow(), "workflows.template.data.BasicWorkFlow")
    initBasicWorkFlow(result, propertiesHashMap, pageContext)

method getName*(this: BasicWorkFlow): string {.discardable.} =
        return jCastString(this.getPropertiesHashMap().get(WorkFlowData.getInstance().NAME))

method getPropertiesHashMap*(this: BasicWorkFlow): HashMap {.base, discardable.} =
        return this.propertiesHashMap

method getPageContext*(this: BasicWorkFlow): PageContext {.base, discardable.} =
        return this.pageContext

method process*(this: BasicWorkFlow): int32 {.discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().WORKFLOW):
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS)
        if this.validationDomNodeInterface.isValid().booleanValue():
            this.pageContext.getOut().print(this.validationDomNodeInterface.view())
            return jValueOfInt(TagSupport.EVAL_BODY_INCLUDE)
        else:
            this.pageContext.getOut().print(this.validationDomNodeInterface.validationInfo())
            return jValueOfInt(TagSupport.SKIP_BODY)


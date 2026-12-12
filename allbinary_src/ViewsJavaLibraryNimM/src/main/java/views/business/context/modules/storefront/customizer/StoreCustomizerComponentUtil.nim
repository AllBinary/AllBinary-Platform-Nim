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
# package views.business.context.modules.storefront.customizer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule

type
    StoreCustomizerComponentUtil* = ref object of JObject
        logUtil*: LogUtil

proc newStoreCustomizerComponentUtil*(): StoreCustomizerComponentUtil
proc initStoreCustomizerComponentUtil*(this: StoreCustomizerComponentUtil)
proc getInstance*(t: typedesc[StoreCustomizerComponentUtil]): StoreCustomizerComponentUtil {.discardable.}
method generate*(this: StoreCustomizerComponentUtil, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): string {.base, discardable.}
method generate*(this: StoreCustomizerComponentUtil, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, allViewsToBeModifiedVector: BasicArrayList) {.base.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/visual/transform/generator/TransformGeneratorUtil as TransformGeneratorUtilModule
export TransformGeneratorUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfo as TransformInfoModule
export TransformInfoModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import views/business/context/modules/storefront/customizer/CustomizerUtil as CustomizerUtilModule
export CustomizerUtilModule

var StoreCustomizerComponentUtil_instanceValue: StoreCustomizerComponentUtil
var StoreCustomizerComponentUtil_instanceSet = false
var StoreCustomizerComponentUtil_instanceFailed = false
proc instance*(t: typedesc[StoreCustomizerComponentUtil]): StoreCustomizerComponentUtil =
    if not StoreCustomizerComponentUtil_instanceSet:
        StoreCustomizerComponentUtil_instanceSet = true
        try:
            StoreCustomizerComponentUtil_instanceValue = newStoreCustomizerComponentUtil()
        except JException:
            StoreCustomizerComponentUtil_instanceFailed = true
            raise
    elif StoreCustomizerComponentUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreCustomizerComponentUtil")
    StoreCustomizerComponentUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsStoreCustomizerComponentUtil(this: StoreCustomizerComponentUtil) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[StoreCustomizerComponentUtil]): StoreCustomizerComponentUtil {.discardable.} =
        return StoreCustomizerComponentUtil.instance

proc initStoreCustomizerComponentUtil*(this: StoreCustomizerComponentUtil) =
        this.initFieldsStoreCustomizerComponentUtil()
        discard

proc newStoreCustomizerComponentUtil*(): StoreCustomizerComponentUtil =
    result = jnewNamed(StoreCustomizerComponentUtil(), "views.business.context.modules.storefront.customizer.StoreCustomizerComponentUtil")
    initStoreCustomizerComponentUtil(result)

method generate*(this: StoreCustomizerComponentUtil, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): string {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("Generating Modified Views For: ") & jstr(transformInfoInterface.getName()), this, "generateModifiedViews()")
        let customizerUtil: CustomizerUtil = CustomizerUtil.getInstance()
        var allCustomizedViews: BasicArrayList = customizerUtil.getTransformInfoObjectConfigGroupComponentNodes(transformInfoInterface)
        let size: int32 = allCustomizedViews.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var nextTransformInfoInterface: TransformInfo = TransformInfo(JObject(allCustomizedViews.get(index)))
                var allViewsToBeModified: BasicArrayList = customizerUtil.getTransformInfoObjectConfigComponentNodesToCustomize(transformInfoInterface, nextTransformInfoInterface)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtil.putF(jstr("View or component that was modified by a Customizer: ") & jstr(nextTransformInfoInterface.getName()), this, "generateModifiedViews()")
                this.generate(abeClientInformation, transformInfoInterface, allViewsToBeModified)
        return StringUtil.getInstance().EMPTY_STRING

method generate*(this: StoreCustomizerComponentUtil, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, allViewsToBeModifiedVector: BasicArrayList) {.base.} =
        let customizerUtil: CustomizerUtil = CustomizerUtil.getInstance()
        let size: int32 = allViewsToBeModifiedVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var nextTransformInfoInterface: TransformInfo = TransformInfo(JObject(allViewsToBeModifiedVector.get(index)))
                var specifiedTransformInfoInterface: TransformInfoInterface = customizerUtil.getTransformInfoInterfaceToCustomize(transformInfoInterface, nextTransformInfoInterface)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtil.putF(jstr("Retrieved: ") & jstr(specifiedTransformInfoInterface.getName()), this, "generateModifiedViews()")
                TransformGeneratorUtil.getInstance().generate(abeClientInformation, nextTransformInfoInterface, specifiedTransformInfoInterface)

when defined(jStaticCheck):
    proc jStaticCheckStoreCustomizerComponentUtil() {.used.} =
        discard StoreCustomizerComponentUtil.getInstance()
        discard StoreCustomizerComponentUtil.instance


when defined(jClinits):
    proc jclinitStoreCustomizerComponentUtil*() =
        discard StoreCustomizerComponentUtil.instance



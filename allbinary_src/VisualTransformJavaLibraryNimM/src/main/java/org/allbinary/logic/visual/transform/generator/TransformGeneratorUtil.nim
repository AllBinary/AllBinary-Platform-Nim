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
# package org.allbinary.logic.visual.transform.generator

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoDomNode as TransformInfoDomNodeModule
export TransformInfoDomNodeModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule

type
    TransformGeneratorUtil* = ref object of JObject
        logUtil*: LogUtil

proc newTransformGeneratorUtil*(): TransformGeneratorUtil
proc initTransformGeneratorUtil*(this: TransformGeneratorUtil)
proc getInstance*(t: typedesc[TransformGeneratorUtil]): TransformGeneratorUtil {.discardable.}
method generate*(this: TransformGeneratorUtil, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, ownerTransformInfoInterface: TransformInfoInterface) {.base.}
method generate*(this: TransformGeneratorUtil, abeClientInformation: AbeClientInformationInterface, transformInfoDomNode: TransformInfoDomNode, ownerTransformInfoInterface: TransformInfoInterface) {.base.}

import org/allbinary/logic/io/InputOutputTypeData as InputOutputTypeDataModule
export InputOutputTypeDataModule
import org/allbinary/logic/visual/transform/TransformFactory as TransformFactoryModule
export TransformFactoryModule
import org/allbinary/logic/visual/transform/TransformInterface as TransformInterfaceModule
export TransformInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule
import org/allbinary/logic/visual/transform/info/objectConfig/generator/StoreFileGenerator as StoreFileGeneratorModule
export StoreFileGeneratorModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var TransformGeneratorUtil_instanceValue: TransformGeneratorUtil
var TransformGeneratorUtil_instanceSet = false
var TransformGeneratorUtil_instanceFailed = false
proc instance*(t: typedesc[TransformGeneratorUtil]): TransformGeneratorUtil =
    if not TransformGeneratorUtil_instanceSet:
        TransformGeneratorUtil_instanceSet = true
        try:
            TransformGeneratorUtil_instanceValue = newTransformGeneratorUtil()
        except JException:
            TransformGeneratorUtil_instanceFailed = true
            raise
    elif TransformGeneratorUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformGeneratorUtil")
    TransformGeneratorUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransformGeneratorUtil(this: TransformGeneratorUtil) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[TransformGeneratorUtil]): TransformGeneratorUtil {.discardable.} =
        return TransformGeneratorUtil.instance

proc initTransformGeneratorUtil*(this: TransformGeneratorUtil) =
        this.initFieldsTransformGeneratorUtil()
        discard

proc newTransformGeneratorUtil*(): TransformGeneratorUtil =
    result = jnewNamed(TransformGeneratorUtil(), "org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil")
    initTransformGeneratorUtil(result)

method generate*(this: TransformGeneratorUtil, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, ownerTransformInfoInterface: TransformInfoInterface) {.base.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("Generating View: ") & jstr(transformInfoInterface.getName()), this, "generate()")
            var componentInterface: TransformInterface = TransformFactory.getInstance().getInstance(abeClientInformation, transformInfoInterface.getName(), ownerTransformInfoInterface)
            var jresult: string = componentInterface.view()
            var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(componentInterface.getTransformInfoInterface()))
            var inputOutputTypeData: InputOutputTypeData = InputOutputTypeData.getInstance()
            if jIndexOf(jresult, "<HTML>") >= 0:
                httpTransformInfoInterface.getPropertiesHashMap().put(inputOutputTypeData.NAME, inputOutputTypeData.DEFAULT)
                discard
            else:
                httpTransformInfoInterface.getPropertiesHashMap().put(inputOutputTypeData.NAME, inputOutputTypeData.DEFAULT_FRAGMENT)
            newStoreFileGenerator(componentInterface.getTransformInfoInterface()).process(jresult)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to generate a view", this, "generate()", e)
            raise e

method generate*(this: TransformGeneratorUtil, abeClientInformation: AbeClientInformationInterface, transformInfoDomNode: TransformInfoDomNode, ownerTransformInfoInterface: TransformInfoInterface) {.base.} =
        this.generate(abeClientInformation, transformInfoDomNode.getTransformInfoInterface(), ownerTransformInfoInterface)

when defined(jStaticCheck):
    proc jStaticCheckTransformGeneratorUtil() {.used.} =
        discard TransformGeneratorUtil.getInstance()
        discard TransformGeneratorUtil.instance


when defined(jClinits):
    proc jclinitTransformGeneratorUtil*() =
        discard TransformGeneratorUtil.instance



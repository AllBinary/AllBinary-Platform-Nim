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
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigInterface as TransformInfoObjectConfigInterfaceModule
export TransformInfoObjectConfigInterfaceModule

type
    TransformsGeneratorUtil* = ref object of JObject
        logUtil*: LogUtil

proc newTransformsGeneratorUtil*(): TransformsGeneratorUtil
proc initTransformsGeneratorUtil*(this: TransformsGeneratorUtil)
proc getInstance*(t: typedesc[TransformsGeneratorUtil]): TransformsGeneratorUtil {.discardable.}
method generateComponentsFromObjectConfig*(this: TransformsGeneratorUtil, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, group: string): string {.base, discardable.}
method generateComponentsFromObjectConfig*(this: TransformsGeneratorUtil, abeClientInformation: AbeClientInformationInterface, transformInfoObjectConfigInterface: TransformInfoObjectConfigInterface, transformInfoInterface: TransformInfoInterface, group: string): string {.base, discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/info/TransformInfoDomNode as TransformInfoDomNodeModule
export TransformInfoDomNodeModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/transform/generator/TransformGeneratorUtil as TransformGeneratorUtilModule
export TransformGeneratorUtilModule

var TransformsGeneratorUtil_instanceValue: TransformsGeneratorUtil
var TransformsGeneratorUtil_instanceSet = false
var TransformsGeneratorUtil_instanceFailed = false
proc instance*(t: typedesc[TransformsGeneratorUtil]): TransformsGeneratorUtil =
    if not TransformsGeneratorUtil_instanceSet:
        TransformsGeneratorUtil_instanceSet = true
        try:
            TransformsGeneratorUtil_instanceValue = newTransformsGeneratorUtil()
        except JException:
            TransformsGeneratorUtil_instanceFailed = true
            raise
    elif TransformsGeneratorUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformsGeneratorUtil")
    TransformsGeneratorUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransformsGeneratorUtil(this: TransformsGeneratorUtil) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[TransformsGeneratorUtil]): TransformsGeneratorUtil {.discardable.} =
        return TransformsGeneratorUtil.instance

proc initTransformsGeneratorUtil*(this: TransformsGeneratorUtil) =
        this.initFieldsTransformsGeneratorUtil()
        discard

proc newTransformsGeneratorUtil*(): TransformsGeneratorUtil =
    result = jnewNamed(TransformsGeneratorUtil(), "org.allbinary.logic.visual.transform.generator.TransformsGeneratorUtil")
    initTransformsGeneratorUtil(result)

method generateComponentsFromObjectConfig*(this: TransformsGeneratorUtil, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, group: string): string {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("Started Group: ") & jstr(group), this, "generateComponentsFromObjectConfig(2)")
        var transformInfoObjectConfigInterface: TransformInfoObjectConfigInterface = transformInfoInterface.getObjectConfigInterface()
        var jresult: string = this.generateComponentsFromObjectConfig(abeClientInformation, transformInfoObjectConfigInterface, transformInfoInterface, group)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("End Group: ") & jstr(group), this, "generateComponentsFromObjectConfig(2)")
        return jresult

method generateComponentsFromObjectConfig*(this: TransformsGeneratorUtil, abeClientInformation: AbeClientInformationInterface, transformInfoObjectConfigInterface: TransformInfoObjectConfigInterface, transformInfoInterface: TransformInfoInterface, group: string): string {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("Started Group: ") & jstr(group), this, "generateComponentsFromObjectConfig()")
        var transformInfoObjectConfigComponentVector: BasicArrayList = transformInfoObjectConfigInterface.getTransformsGroup(group)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Processing ")
            stringBuffer.appendint(transformInfoObjectConfigComponentVector.size())
            stringBuffer.append(" Components Group: ")
            stringBuffer.append(group)
            this.logUtil.putF(stringBuffer.toString(), this, "generateComponentsFromObjectConfig()")
        if transformInfoObjectConfigComponentVector.size() < 1:
            raise newJException("Exception", "No Pages Generated For Template.")
        let size: int32 = transformInfoObjectConfigComponentVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var transformInfoObjectConfigComponent: TransformInfoDomNode = TransformInfoDomNode(JObject(transformInfoObjectConfigComponentVector.get(index)))
                TransformGeneratorUtil.getInstance().generate(abeClientInformation, transformInfoObjectConfigComponent, transformInfoInterface)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("Done Group: ") & jstr(group), this, "generateComponentsFromObjectConfig()")
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("<!-- Generated all template views successfully for View: ")
        stringBuffer.append(transformInfoInterface.getName())
        stringBuffer.append("-->")
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckTransformsGeneratorUtil() {.used.} =
        discard TransformsGeneratorUtil.getInstance()
        discard TransformsGeneratorUtil.instance


when defined(jClinits):
    proc jclinitTransformsGeneratorUtil*() =
        discard TransformsGeneratorUtil.instance



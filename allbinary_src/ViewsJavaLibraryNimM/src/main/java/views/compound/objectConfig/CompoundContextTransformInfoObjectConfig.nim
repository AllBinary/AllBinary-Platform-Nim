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
# package views.compound.objectConfig

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/ByteArrayInputStream as ByteArrayInputStreamModule
export ByteArrayInputStreamModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/logic/visual/transform/info/objectConfig/GenericStoreTransformInfoObjectConfig as GenericStoreTransformInfoObjectConfigModule
export GenericStoreTransformInfoObjectConfigModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    CompoundContextTransformInfoObjectConfig* = ref object of GenericStoreTransformInfoObjectConfig
        logUtilOfCompoundContextTransformInfoObjectConfig*: LogUtil

proc newCompoundContextTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): CompoundContextTransformInfoObjectConfig
proc newCompoundContextTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document): CompoundContextTransformInfoObjectConfig
proc newCompoundContextTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, name: string, `type`: string): CompoundContextTransformInfoObjectConfig
proc initCompoundContextTransformInfoObjectConfig*(this: CompoundContextTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface)
proc initCompoundContextTransformInfoObjectConfig*(this: CompoundContextTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document)
proc initCompoundContextTransformInfoObjectConfig*(this: CompoundContextTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, name: string, `type`: string)
method get*(this: CompoundContextTransformInfoObjectConfig): string {.base, discardable.}
method createInputStream*(this: CompoundContextTransformInfoObjectConfig): InputStream {.base, discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tree/dom/document/DocumentToNode as DocumentToNodeModule
export DocumentToNodeModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/regex/replace/Replace as ReplaceModule
export ReplaceModule
import org/allbinary/logic/visual/transform/TransformFactory as TransformFactoryModule
export TransformFactoryModule
import org/allbinary/logic/visual/transform/TransformInterface as TransformInterfaceModule
export TransformInterfaceModule
import org/allbinary/logic/visual/transform/info/RootTransformInfoData as RootTransformInfoDataModule
export RootTransformInfoDataModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule
import org/allbinary/logic/visual/transform/info/TransformInfoDomNode as TransformInfoDomNodeModule
export TransformInfoDomNodeModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCompoundContextTransformInfoObjectConfig(this: CompoundContextTransformInfoObjectConfig) =
    this.logUtilOfCompoundContextTransformInfoObjectConfig = LogUtil.getInstance()
    discard

proc initCompoundContextTransformInfoObjectConfig*(this: CompoundContextTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface) =
        initGenericStoreTransformInfoObjectConfig(this, abeClientInformation, transformInfoInterface)
        this.initFieldsCompoundContextTransformInfoObjectConfig()

proc newCompoundContextTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): CompoundContextTransformInfoObjectConfig =
    result = jnewNamed(CompoundContextTransformInfoObjectConfig(), "views.compound.objectConfig.CompoundContextTransformInfoObjectConfig")
    initCompoundContextTransformInfoObjectConfig(result, abeClientInformation, transformInfoInterface)

proc initCompoundContextTransformInfoObjectConfig*(this: CompoundContextTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document) =
        initGenericStoreTransformInfoObjectConfig(this, abeClientInformation, transformInfoInterface, document)
        this.initFieldsCompoundContextTransformInfoObjectConfig()
        this.setDocument(this.generate(this.toXmlDoc()))

proc newCompoundContextTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document): CompoundContextTransformInfoObjectConfig =
    result = jnewNamed(CompoundContextTransformInfoObjectConfig(), "views.compound.objectConfig.CompoundContextTransformInfoObjectConfig")
    initCompoundContextTransformInfoObjectConfig(result, abeClientInformation, transformInfoInterface, document)

proc initCompoundContextTransformInfoObjectConfig*(this: CompoundContextTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, name: string, `type`: string) =
        initGenericStoreTransformInfoObjectConfig(this, abeClientInformation, transformInfoInterface, name, `type`)
        this.initFieldsCompoundContextTransformInfoObjectConfig()
        this.setDocument(this.generate(this.toXmlDoc()))

proc newCompoundContextTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, name: string, `type`: string): CompoundContextTransformInfoObjectConfig =
    result = jnewNamed(CompoundContextTransformInfoObjectConfig(), "views.compound.objectConfig.CompoundContextTransformInfoObjectConfig")
    initCompoundContextTransformInfoObjectConfig(result, abeClientInformation, transformInfoInterface, name, `type`)

method get*(this: CompoundContextTransformInfoObjectConfig): string {.base, discardable.} =
        var storeName: string = this.getTransformInfoInterface().getStoreName()
        var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(this.getTransformInfoInterface()))
        var templateNameOverride: string = StringUtil.getInstance().getNonNull(jCastString(httpTransformInfoInterface.getPropertiesHashMap().get(TransformInfoData.getInstance().PARTIAL)))
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(storeName)
        stringBuffer.append(templateNameOverride)
        stringBuffer.append(CommonSeps.getInstance().SPACE)
        stringBuffer.append(RootTransformInfoData.NAME)
        var rootComponentInterface: TransformInterface = TransformFactory.getInstance().getInstance(this.abeClientInformation, stringBuffer.toString(), this.getTransformInfoInterface())
        var viewVector: BasicArrayList = this.getTransformDomNodes()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfCompoundContextTransformInfoObjectConfig.putF(jstr("Root View Called with: ") & jstr(viewVector.size()), this, "get(transformInfoInterface)")
        var rootView: string = rootComponentInterface.view()
        let startXMLHeader: string = "<xsl:text disable-output-escaping=\"yes\" ><![CDATA["
        let endXMLHeader: string = "]]></xsl:text>"
        let size: int32 = viewVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var objectConfigTransformInfoDomNode: TransformInfoDomNode = TransformInfoDomNode(JObject(viewVector.get(index)))
                var templateKey: string = objectConfigTransformInfoDomNode.getReplaceKey()
                var componentInterface: TransformInterface = TransformFactory.getInstance().getInstance(this.abeClientInformation, objectConfigTransformInfoDomNode.getTransformInfoInterface().getName(), this.getTransformInfoInterface())
                var replacementViewString: string = componentInterface.view()
                replacementViewString = DocumentToNode.convertDocumentToNodeString(replacementViewString)
                stringBuffer.delete(0, stringBuffer.length())
                stringBuffer.append(startXMLHeader)
                stringBuffer.append(replacementViewString)
                stringBuffer.append(endXMLHeader)
                var templateValue: string = stringBuffer.toString()
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    stringBuffer.delete(0, stringBuffer.length())
                    stringBuffer.append("Replacing: ")
                    stringBuffer.append(templateKey)
                    stringBuffer.append(" with ")
                    stringBuffer.append(templateValue)
                    this.logUtilOfCompoundContextTransformInfoObjectConfig.putF(stringBuffer.toString(), this, "get()")
                var replace: Replace = newReplace(templateKey, templateValue)
                rootView = replace.all(rootView)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfCompoundContextTransformInfoObjectConfig.putF(jstr("End: Result of a compound view: ") & jstr(rootView), this, "get()")
        return rootView

method createInputStream*(this: CompoundContextTransformInfoObjectConfig): InputStream {.base, discardable.} =
        var completeTemplateViewBytes: JArray[int8] = jGetBytes(this.get())
        var bais: ByteArrayInputStream = newByteArrayInputStream(completeTemplateViewBytes)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfCompoundContextTransformInfoObjectConfig.putF(jstr("Template: ") & jstr(jNewString(completeTemplateViewBytes)), this, "createInputStream()")
        return bais

when declared(newCompoundContextTransformInfoObjectConfigHook2):
    newCompoundContextTransformInfoObjectConfigHook2 = proc (abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): GenericStoreTransformInfoObjectConfig = newCompoundContextTransformInfoObjectConfig(abeClientInformation, transformInfoInterface)

when declared(newCompoundContextTransformInfoObjectConfigHook3):
    newCompoundContextTransformInfoObjectConfigHook3 = proc (abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document): GenericStoreTransformInfoObjectConfig = newCompoundContextTransformInfoObjectConfig(abeClientInformation, transformInfoInterface, document)

when declared(newCompoundContextTransformInfoObjectConfigHook4):
    newCompoundContextTransformInfoObjectConfigHook4 = proc (abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, name: string, `type`: string): GenericStoreTransformInfoObjectConfig = newCompoundContextTransformInfoObjectConfig(abeClientInformation, transformInfoInterface, name, `type`)


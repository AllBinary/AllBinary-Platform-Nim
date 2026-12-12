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
# package org.allbinary.logic.visual.transform.info.objectConfig

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttp as TransformInfoHttpModule
export TransformInfoHttpModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfig as TransformInfoObjectConfigModule
export TransformInfoObjectConfigModule

type
    GenericStoreTransformInfoObjectConfig* = ref object of TransformInfoObjectConfig
        logUtilOfGenericStoreTransformInfoObjectConfig*: LogUtil
        abeClientInformation*: AbeClientInformationInterface

proc newGenericStoreTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): GenericStoreTransformInfoObjectConfig
proc newGenericStoreTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document): GenericStoreTransformInfoObjectConfig
proc newGenericStoreTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, name: string, `type`: string): GenericStoreTransformInfoObjectConfig
proc initGenericStoreTransformInfoObjectConfig*(this: GenericStoreTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface)
proc initGenericStoreTransformInfoObjectConfig*(this: GenericStoreTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document)
proc initGenericStoreTransformInfoObjectConfig*(this: GenericStoreTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, name: string, `type`: string)
method generate*(this: GenericStoreTransformInfoObjectConfig, objectConfigDocument: Document): Document {.base, discardable.}
method createReplaceHashMap*(this: GenericStoreTransformInfoObjectConfig, transformInfoHttpStoreInterface: TransformInfoHttp, objectConfigDocumentString: string): HashMap {.base, discardable.}
method createHashMap*(this: GenericStoreTransformInfoObjectConfig, transformInfoHttpStoreInterface: TransformInfoHttp, objectConfigDocumentString: string): HashMap {.base, discardable.}
method generate*(this: GenericStoreTransformInfoObjectConfig, objectConfigDocumentString: string, hashMap: HashMap): Document {.base, discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/regex/replace/Replace as ReplaceModule
export ReplaceModule
import org/allbinary/logic/visual/transform/info/RootTransformInfoData as RootTransformInfoDataModule
export RootTransformInfoDataModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule
import org/allbinary/logic/visual/transform/template/TransformTemplateFactory as TransformTemplateFactoryModule
export TransformTemplateFactoryModule
import org/allbinary/logic/visual/transform/template/TransformTemplateInterface as TransformTemplateInterfaceModule
export TransformTemplateInterfaceModule
import org/allbinary/logic/visual/transform/template/util/TransformTemplateCustomizerUtil as TransformTemplateCustomizerUtilModule
export TransformTemplateCustomizerUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigData as TransformInfoObjectConfigDataModule
export TransformInfoObjectConfigDataModule


# Java field initializers run after the base initializer
proc initFieldsGenericStoreTransformInfoObjectConfig(this: GenericStoreTransformInfoObjectConfig) =
    this.logUtilOfGenericStoreTransformInfoObjectConfig = LogUtil.getInstance()
    
    discard

proc initGenericStoreTransformInfoObjectConfig*(this: GenericStoreTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface) =
        initTransformInfoObjectConfig(this, transformInfoInterface)
        this.initFieldsGenericStoreTransformInfoObjectConfig()
        this.abeClientInformation = abeClientInformation

proc newGenericStoreTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): GenericStoreTransformInfoObjectConfig =
    result = jnewNamed(GenericStoreTransformInfoObjectConfig(), "org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig")
    initGenericStoreTransformInfoObjectConfig(result, abeClientInformation, transformInfoInterface)

proc initGenericStoreTransformInfoObjectConfig*(this: GenericStoreTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document) =
        initTransformInfoObjectConfig(this, transformInfoInterface, document)
        this.initFieldsGenericStoreTransformInfoObjectConfig()
        this.abeClientInformation = abeClientInformation
        this.setDocument(this.generate(this.toXmlDoc()))

proc newGenericStoreTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document): GenericStoreTransformInfoObjectConfig =
    result = jnewNamed(GenericStoreTransformInfoObjectConfig(), "org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig")
    initGenericStoreTransformInfoObjectConfig(result, abeClientInformation, transformInfoInterface, document)

proc initGenericStoreTransformInfoObjectConfig*(this: GenericStoreTransformInfoObjectConfig, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, name: string, `type`: string) =
        initTransformInfoObjectConfig(this, transformInfoInterface, name, `type`)
        this.initFieldsGenericStoreTransformInfoObjectConfig()
        this.abeClientInformation = abeClientInformation
        this.setDocument(this.generate(this.toXmlDoc()))

proc newGenericStoreTransformInfoObjectConfig*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, name: string, `type`: string): GenericStoreTransformInfoObjectConfig =
    result = jnewNamed(GenericStoreTransformInfoObjectConfig(), "org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig")
    initGenericStoreTransformInfoObjectConfig(result, abeClientInformation, transformInfoInterface, name, `type`)

method generate*(this: GenericStoreTransformInfoObjectConfig, objectConfigDocument: Document): Document {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("TransformInfo: ")
            if (not jIsNil(this.getTransformInfoInterface())):
                stringBuffer.append(this.getTransformInfoInterface().getName())
                discard
            else:
                stringBuffer.append("No Owner!?#@")
            this.logUtilOfGenericStoreTransformInfoObjectConfig.putF(stringBuffer.toString(), this, "generate()")
        let transformInfoHttpStoreInterface: TransformInfoHttp = TransformInfoHttp(JObject(this.getTransformInfoInterface()))
        let objectConfigDocumentString: string = XmlDocumentHelper.toString(objectConfigDocument)
        let replaceHashMap: HashMap = this.createReplaceHashMap(transformInfoHttpStoreInterface, objectConfigDocumentString)
        return this.generate(objectConfigDocumentString, replaceHashMap)

method createReplaceHashMap*(this: GenericStoreTransformInfoObjectConfig, transformInfoHttpStoreInterface: TransformInfoHttp, objectConfigDocumentString: string): HashMap {.base, discardable.} =
        var storeName: string = transformInfoHttpStoreInterface.getStoreName()
        let hashMap: HashMap = this.createHashMap(transformInfoHttpStoreInterface, objectConfigDocumentString)
        let transformInfoObjectConfigData: TransformInfoObjectConfigData = TransformInfoObjectConfigData.getInstance()
        hashMap.put(jstr(transformInfoObjectConfigData.VARKEY) & jstr(StoreFrontData.getInstance().NAME), storeName)
        let pageName: string = TransformTemplateCustomizerUtil.getInstance().getPageNameHack(this.getTransformInfoInterface().getName(), storeName)
        hashMap.put(jstr(transformInfoObjectConfigData.VARKEY) & jstr(TransformInfoData.getInstance().PARTIAL), pageName)
        return hashMap

method createHashMap*(this: GenericStoreTransformInfoObjectConfig, transformInfoHttpStoreInterface: TransformInfoHttp, objectConfigDocumentString: string): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        var storeName: string = transformInfoHttpStoreInterface.getStoreName()
        var propertiesHashMap: HashMap = transformInfoHttpStoreInterface.getPropertiesHashMap()
        var templateNameOverride: string = StringUtil.getInstance().getNonNull(jCastString(propertiesHashMap.get(TransformInfoData.getInstance().PARTIAL)))
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfGenericStoreTransformInfoObjectConfig.putF(jstr("TemplateNameOverride: ") & jstr(templateNameOverride), this, "generate()")
        var templateNameStringBuffer: StringMaker = newStringMaker()
        templateNameStringBuffer.append(storeName)
        templateNameStringBuffer.append(templateNameOverride)
        templateNameStringBuffer.append(CommonSeps.getInstance().SPACE)
        templateNameStringBuffer.append(RootTransformInfoData.NAME)
        var templateNameKey: string = jstr(TransformInfoObjectConfigData.getInstance().VARKEY) & jstr(TransformInfoData.getInstance().OWNER)
        if jIndexOf(objectConfigDocumentString, templateNameKey) != -1:
            var templateInterface: TransformTemplateInterface = TransformTemplateFactory.getInstance().getInstance(this.abeClientInformation, templateNameStringBuffer.toString(), transformInfoHttpStoreInterface.getPropertiesHashMap(), transformInfoHttpStoreInterface.getPageContext())
            var selectedTemplate: string = templateInterface.getName()
            hashMap.put(templateNameKey, selectedTemplate)
        return hashMap

method generate*(this: GenericStoreTransformInfoObjectConfig, objectConfigDocumentString: string, hashMap: HashMap): Document {.base, discardable.} =
        var replace: Replace = newReplace(hashMap)
        var newObjectConfigDocument: Document = DomDocumentHelper.create(replace.all(objectConfigDocumentString))
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfGenericStoreTransformInfoObjectConfig.putF(jstr("Final ObjectConfig: ") & jstr(XmlDocumentHelper.toString(newObjectConfigDocument)), this, "generate()")
        return newObjectConfigDocument

when declared(newGenericStoreTransformInfoObjectConfigHook2):
    newGenericStoreTransformInfoObjectConfigHook2 = proc (abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): TransformInfoObjectConfig = newGenericStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface)

when declared(newGenericStoreTransformInfoObjectConfigHook3):
    newGenericStoreTransformInfoObjectConfigHook3 = proc (abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document): TransformInfoObjectConfig = newGenericStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface, document)

when declared(newGenericStoreTransformInfoObjectConfigHook4):
    newGenericStoreTransformInfoObjectConfigHook4 = proc (abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, name: string, `type`: string): TransformInfoObjectConfig = newGenericStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface, name, `type`)


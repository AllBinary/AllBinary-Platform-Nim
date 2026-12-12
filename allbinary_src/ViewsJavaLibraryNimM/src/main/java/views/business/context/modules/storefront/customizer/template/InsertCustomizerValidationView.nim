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
# package views.business.context.modules.storefront.customizer.template

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/ValidationComponentInterface as ValidationComponentInterfaceModule
export ValidationComponentInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

#Sets Template Type
type
    InsertCustomizerValidationView* = ref object of HttpStoreComponentView
        logUtilOfInsertCustomizerValidationView*: LogUtil
        viewName*: string

converter jAsValidationComponentInterface*(value: InsertCustomizerValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: InsertCustomizerValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: InsertCustomizerValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: InsertCustomizerValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: InsertCustomizerValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newInsertCustomizerValidationView*(transformInfoInterface: TransformInfoInterface): InsertCustomizerValidationView
proc initInsertCustomizerValidationView*(this: InsertCustomizerValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: InsertCustomizerValidationView): bool {.base, discardable.}
method validationInfo*(this: InsertCustomizerValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: InsertCustomizerValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: InsertCustomizerValidationView, document: Document): Node {.base, discardable.}
method view*(this: InsertCustomizerValidationView): string {.discardable.}
method getTransformInfoInterface*(this: InsertCustomizerValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder as TransformInfoEntityBuilderModule
export TransformInfoEntityBuilderModule
import org/allbinary/logic/communication/http/request/RequestParams as RequestParamsModule
export RequestParamsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/visual/transform/TransformFactory as TransformFactoryModule
export TransformFactoryModule
import org/allbinary/logic/visual/transform/TransformInterface as TransformInterfaceModule
export TransformInterfaceModule
import org/allbinary/logic/visual/transform/info/GeneratorTransformInfoData as GeneratorTransformInfoDataModule
export GeneratorTransformInfoDataModule
import org/allbinary/logic/visual/transform/info/TransformInfo as TransformInfoModule
export TransformInfoModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule
import org/allbinary/logic/visual/transform/info/TransformInfosData as TransformInfosDataModule
export TransformInfosDataModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import views/business/context/modules/storefront/customizer/template/objectConfig/InsertTemplateCustomizerTransformInfoObjectConfig as InsertTemplateCustomizerTransformInfoObjectConfigModule
export InsertTemplateCustomizerTransformInfoObjectConfigModule
import views/business/context/modules/storefront/customizer/template/objectConfig/NoTemplateTransformInfoObjectConfig as NoTemplateTransformInfoObjectConfigModule
export NoTemplateTransformInfoObjectConfigModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import views/ValidationOnlyTempUtil as ValidationOnlyTempUtilModule
export ValidationOnlyTempUtilModule


# Java field initializers run after the base initializer
proc initFieldsInsertCustomizerValidationView(this: InsertCustomizerValidationView) =
    this.logUtilOfInsertCustomizerValidationView = LogUtil.getInstance()
    
    discard

proc initInsertCustomizerValidationView*(this: InsertCustomizerValidationView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsInsertCustomizerValidationView()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfInsertCustomizerValidationView.putF(jstr("View Name: ") & jstr(transformInfoInterface.getName()), this, this.commonStrings.CONSTRUCTOR)
        var requestHashMap: HashMap = newRequestParams(this.getPageContext()).toHashMap()
        this.viewName = jCastString(requestHashMap.get(TransformInfoData.getInstance().NAME))

proc newInsertCustomizerValidationView*(transformInfoInterface: TransformInfoInterface): InsertCustomizerValidationView =
    result = jnewNamed(InsertCustomizerValidationView(), "views.business.context.modules.storefront.customizer.template.InsertCustomizerValidationView")
    initInsertCustomizerValidationView(result, transformInfoInterface)

method isValid*(this: InsertCustomizerValidationView): bool {.base, discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfInsertCustomizerValidationView.putF("Started Validation", this, this.commonStrings.IS_VALID)
            var isValid: bool = true
            if StringValidationUtil.getInstance().isEmpty(this.viewName):
                isValid = false
                discard
            else:
                var objectConfig: NoTemplateTransformInfoObjectConfig = newNoTemplateTransformInfoObjectConfig(this.getTransformInfoInterface(), this.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc())
                let componentVector: BasicArrayList = objectConfig.getGroupTransforms()
                let size: int32 = componentVector.size()
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("Pointing ")
                    stringBuffer.appendint(componentVector.size())
                    stringBuffer.append(" Components")
                    this.logUtilOfInsertCustomizerValidationView.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
                block:
                    var index: int32 = 0
                    while index < size:
                        defer: index = index +% 1
                        var transformInfo: TransformInfo = TransformInfo(JObject(componentVector.get(index)))
                        var transformInfoName: string = transformInfo.getName()
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                            this.logUtilOfInsertCustomizerValidationView.putF(jstr("Setting Template Component with ViewName: ") & jstr(transformInfoName), this, this.commonStrings.IS_VALID)
                        var componentInterface: TransformInterface = TransformFactory.getInstance().getInstance(this.abeClientInformation, transformInfoName, this.getTransformInfoInterface())
                        var templateViewObjectConfig: InsertTemplateCustomizerTransformInfoObjectConfig = newInsertTemplateCustomizerTransformInfoObjectConfig(componentInterface.getTransformInfoInterface(), componentInterface.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc())
                        var storeName: string = this.getTransformInfoInterface().getStoreName()
                        var endIndex: int32 = jIndexOf(this.viewName, storeName) +% jLength(storeName)
                        var storePrepend: string = jSubstring(this.viewName, 0, endIndex)
                        var viewNamePostfix: string = jSubstring(this.viewName, endIndex, jLength(this.viewName))
                        var newViewNameStringBuffer: StringMaker = newStringMaker()
                        newViewNameStringBuffer.append(storePrepend)
                        var commonSeps: CommonSeps = CommonSeps.getInstance()
                        var transformInfosData: TransformInfosData = TransformInfosData.getInstance()
                        if jIndexOf(transformInfoName, transformInfosData.SMALL_PREVIEW) >= 0:
                            newViewNameStringBuffer.append(commonSeps.SPACE)
                            newViewNameStringBuffer.append(transformInfosData.SMALL_PREVIEW)
                            discard
                        elif jIndexOf(transformInfoName, transformInfosData.PREVIEW) >= 0:
                            newViewNameStringBuffer.append(commonSeps.SPACE)
                            newViewNameStringBuffer.append(transformInfosData.PREVIEW)
                        newViewNameStringBuffer.append(commonSeps.SPACE)
                        newViewNameStringBuffer.append(viewNamePostfix)
                        if jIndexOf(transformInfoName, GeneratorTransformInfoData.NAME) >= 0:
                            newViewNameStringBuffer.append(commonSeps.SPACE)
                            newViewNameStringBuffer.append(GeneratorTransformInfoData.NAME)
                        let newViewName: string = newViewNameStringBuffer.toString()
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                            var stringBuffer: StringMaker = newStringMaker()
                            stringBuffer.append("Template Component: ")
                            stringBuffer.append(transformInfoName)
                            stringBuffer.append("\n Now Pointing To View Name: ")
                            stringBuffer.append(newViewName)
                            this.logUtilOfInsertCustomizerValidationView.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
                        templateViewObjectConfig.set(newViewName)
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                            var stringBuffer: StringMaker = newStringMaker()
                            stringBuffer.append("Template Component: ")
                            stringBuffer.append(transformInfoName)
                            stringBuffer.append("\n with ObjectConfig: ")
                            stringBuffer.append(templateViewObjectConfig.toString())
                            this.logUtilOfInsertCustomizerValidationView.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
                        componentInterface.getTransformInfoInterface().setObjectConfigInterface(templateViewObjectConfig)
                        var updatedTransformInfoHashMap: HashMap = componentInterface.getTransformInfoInterface().toHashMap()
                        TransformInfoEntityBuilder.getInstance().update(updatedTransformInfoHashMap)
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInsertCustomizerValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: InsertCustomizerValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Error: Template Name Is Empty.")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInsertCustomizerValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: InsertCustomizerValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: InsertCustomizerValidationView, document: Document): Node {.base, discardable.} =
        return nil

method view*(this: InsertCustomizerValidationView): string {.discardable.} =
        return ValidationOnlyTempUtil.getInstance().view(this)

method getTransformInfoInterface*(this: InsertCustomizerValidationView): TransformInfoInterface {.discardable.} =
        return procCall(HttpStoreComponentView(this).getTransformInfoInterface())

when declared(newInsertCustomizerValidationViewHook1):
    newInsertCustomizerValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newInsertCustomizerValidationView(transformInfoInterface)


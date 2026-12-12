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
# package views.business.context.modules.storefront.customizer.includes.style.theme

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
import views/business/context/modules/storefront/customizer/includes/style/theme/ThemeCustomizerView as ThemeCustomizerViewModule
export ThemeCustomizerViewModule

type
    InsertThemeValidationView* = ref object of ThemeCustomizerView
        logUtilOfInsertThemeValidationView*: LogUtil
        requestHashMap*: HashMap

converter jAsValidationComponentInterface*(value: InsertThemeValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: InsertThemeValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: InsertThemeValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: InsertThemeValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: InsertThemeValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newInsertThemeValidationView*(transformInfoInterface: TransformInfoInterface): InsertThemeValidationView
proc initInsertThemeValidationView*(this: InsertThemeValidationView, transformInfoInterface: TransformInfoInterface)
method toXmlDoc*(this: InsertThemeValidationView): Document {.discardable.}
method isValid*(this: InsertThemeValidationView): bool {.base, discardable.}
method validationInfo*(this: InsertThemeValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: InsertThemeValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: InsertThemeValidationView, document: Document): Node {.base, discardable.}
method view*(this: InsertThemeValidationView): string {.discardable.}
method getTransformInfoInterface*(this: InsertThemeValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/http/request/NameSpaceRequestParams as NameSpaceRequestParamsModule
export NameSpaceRequestParamsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/theme/ThemeValidation as ThemeValidationModule
export ThemeValidationModule
import views/business/context/modules/storefront/customizer/CustomizerUtil as CustomizerUtilModule
export CustomizerUtilModule
import views/business/context/modules/storefront/customizer/StoreCustomizerComponentUtil as StoreCustomizerComponentUtilModule
export StoreCustomizerComponentUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsInsertThemeValidationView(this: InsertThemeValidationView) =
    this.logUtilOfInsertThemeValidationView = LogUtil.getInstance()
    
    discard

proc initInsertThemeValidationView*(this: InsertThemeValidationView, transformInfoInterface: TransformInfoInterface) =
        initThemeCustomizerView(this, transformInfoInterface)
        this.initFieldsInsertThemeValidationView()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfInsertThemeValidationView.putF(this.commonStrings.CONSTRUCTOR, this, "started")
        this.requestHashMap = newNameSpaceRequestParams(this.getPageContext()).toHashMap()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfInsertThemeValidationView.putF(this.commonStrings.CONSTRUCTOR, this, "begin loading theme")

proc newInsertThemeValidationView*(transformInfoInterface: TransformInfoInterface): InsertThemeValidationView =
    result = jnewNamed(InsertThemeValidationView(), "views.business.context.modules.storefront.customizer.includes.style.theme.InsertThemeValidationView")
    initInsertThemeValidationView(result, transformInfoInterface)

method toXmlDoc*(this: InsertThemeValidationView): Document {.discardable.} =
        return nil

method isValid*(this: InsertThemeValidationView): bool {.base, discardable.} =
        try:
            var isValid: bool = true
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfInsertThemeValidationView.putF("Started Validation", this, this.commonStrings.IS_VALID)
            var themeValidation: ThemeValidation = newThemeValidation(this.getTransformInfoInterface(), this.requestHashMap)
            if themeValidation.isValid() == false:
                isValid = false
            this.validationInterface = themeValidation.getCssStyleValidation()
            isValid = this.validationInterface.isValid()
            if isValid == true:
                CustomizerUtil.getInstance().insert(this.getTransformInfoInterface(), DomNodeInterface(JObject(this.validationInterface)))
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInsertThemeValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: InsertThemeValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInsertThemeValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: InsertThemeValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: InsertThemeValidationView, document: Document): Node {.base, discardable.} =
        return nil

method view*(this: InsertThemeValidationView): string {.discardable.} =
        try:
            return StoreCustomizerComponentUtil.getInstance().generate(this.abeClientInformation, this.getTransformInfoInterface())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfInsertThemeValidationView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

method getTransformInfoInterface*(this: InsertThemeValidationView): TransformInfoInterface {.discardable.} =
        return procCall(ThemeCustomizerView(this).getTransformInfoInterface())

when declared(newInsertThemeValidationViewHook1):
    newInsertThemeValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): ThemeCustomizerView = newInsertThemeValidationView(transformInfoInterface)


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
import views/business/context/modules/storefront/customizer/includes/style/css/CssCustomizerView as CssCustomizerViewModule
export CssCustomizerViewModule

type
    NewThemeValidationView* = ref object of CssCustomizerView
        logUtilOfNewThemeValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: NewThemeValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: NewThemeValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: NewThemeValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: NewThemeValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: NewThemeValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newNewThemeValidationView*(transformInfoInterface: TransformInfoInterface): NewThemeValidationView
proc initNewThemeValidationView*(this: NewThemeValidationView, transformInfoInterface: TransformInfoInterface)
method toXmlDoc*(this: NewThemeValidationView): Document {.discardable.}
method isValid*(this: NewThemeValidationView): bool {.base, discardable.}
method validationInfo*(this: NewThemeValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: NewThemeValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: NewThemeValidationView, document: Document): Node {.base, discardable.}
method view*(this: NewThemeValidationView): string {.discardable.}
method getTransformInfoInterface*(this: NewThemeValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/template/customizer/includes/style/css/template/retail/CssStyleValidation as CssStyleValidationModule
export CssStyleValidationModule
import views/business/context/modules/storefront/customizer/CustomizerUtil as CustomizerUtilModule
export CustomizerUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import views/ValidationOnlyTempUtil as ValidationOnlyTempUtilModule
export ValidationOnlyTempUtilModule


# Java field initializers run after the base initializer
proc initFieldsNewThemeValidationView(this: NewThemeValidationView) =
    this.logUtilOfNewThemeValidationView = LogUtil.getInstance()
    discard

proc initNewThemeValidationView*(this: NewThemeValidationView, transformInfoInterface: TransformInfoInterface) =
        initCssCustomizerView(this, transformInfoInterface)
        this.initFieldsNewThemeValidationView()
        this.styleValidationInterface = newCssStyleValidation()

proc newNewThemeValidationView*(transformInfoInterface: TransformInfoInterface): NewThemeValidationView =
    result = jnewNamed(NewThemeValidationView(), "views.business.context.modules.storefront.customizer.includes.style.theme.NewThemeValidationView")
    initNewThemeValidationView(result, transformInfoInterface)

method toXmlDoc*(this: NewThemeValidationView): Document {.discardable.} =
        return nil

method isValid*(this: NewThemeValidationView): bool {.base, discardable.} =
        try:
            CustomizerUtil.getInstance().insert(this.getTransformInfoInterface(), DomNodeInterface(JObject(this.styleValidationInterface)))
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfNewThemeValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: NewThemeValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.styleValidationInterface.validationInfo())
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfNewThemeValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: NewThemeValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: NewThemeValidationView, document: Document): Node {.base, discardable.} =
        return nil

method view*(this: NewThemeValidationView): string {.discardable.} =
        return ValidationOnlyTempUtil.getInstance().view(this)

method getTransformInfoInterface*(this: NewThemeValidationView): TransformInfoInterface {.discardable.} =
        return procCall(CssCustomizerView(this).getTransformInfoInterface())

when declared(newNewThemeValidationViewHook1):
    newNewThemeValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): CssCustomizerView = newNewThemeValidationView(transformInfoInterface)


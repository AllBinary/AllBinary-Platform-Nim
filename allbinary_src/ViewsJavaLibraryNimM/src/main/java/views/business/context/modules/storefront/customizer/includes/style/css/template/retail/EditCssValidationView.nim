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
# package views.business.context.modules.storefront.customizer.includes.style.css.template.retail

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
    EditCssValidationView* = ref object of CssCustomizerView
        logUtilOfEditCssValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: EditCssValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: EditCssValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: EditCssValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: EditCssValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: EditCssValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newEditCssValidationView*(transformInfoInterface: TransformInfoInterface): EditCssValidationView
proc initEditCssValidationView*(this: EditCssValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: EditCssValidationView): bool {.base, discardable.}
method validationInfo*(this: EditCssValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: EditCssValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: EditCssValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: EditCssValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/template/customizer/includes/style/css/template/retail/EditCssStyleValidation as EditCssStyleValidationModule
export EditCssStyleValidationModule
import views/business/context/modules/storefront/customizer/CustomizerUtil as CustomizerUtilModule
export CustomizerUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsEditCssValidationView(this: EditCssValidationView) =
    this.logUtilOfEditCssValidationView = LogUtil.getInstance()
    discard

proc initEditCssValidationView*(this: EditCssValidationView, transformInfoInterface: TransformInfoInterface) =
        initCssCustomizerView(this, transformInfoInterface)
        this.initFieldsEditCssValidationView()

proc newEditCssValidationView*(transformInfoInterface: TransformInfoInterface): EditCssValidationView =
    result = jnewNamed(EditCssValidationView(), "views.business.context.modules.storefront.customizer.includes.style.css.template.retail.EditCssValidationView")
    initEditCssValidationView(result, transformInfoInterface)

method isValid*(this: EditCssValidationView): bool {.base, discardable.} =
        try:
            var document: Document = CustomizerUtil.getInstance().getViewDataForComponentsInObjectConfig(this.getTransformInfoInterface())
            this.styleValidationInterface = newEditCssStyleValidation(document)
            var isValid: bool = jUnboxBoolean(this.styleValidationInterface.isValid())
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfEditCssValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: EditCssValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.styleValidationInterface.validationInfo())
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfEditCssValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: EditCssValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: EditCssValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: EditCssValidationView): TransformInfoInterface {.discardable.} =
        return procCall(CssCustomizerView(this).getTransformInfoInterface())

when declared(newEditCssValidationViewHook1):
    newEditCssValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): CssCustomizerView = newEditCssValidationView(transformInfoInterface)


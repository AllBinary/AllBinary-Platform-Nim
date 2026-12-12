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
    NewCssValidationView* = ref object of CssCustomizerView
        logUtilOfNewCssValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: NewCssValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: NewCssValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: NewCssValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: NewCssValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: NewCssValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newNewCssValidationView*(transformInfoInterface: TransformInfoInterface): NewCssValidationView
proc initNewCssValidationView*(this: NewCssValidationView, transformInfoInterface: TransformInfoInterface)
method toXmlDoc*(this: NewCssValidationView): Document {.discardable.}
method isValid*(this: NewCssValidationView): bool {.base, discardable.}
method validationInfo*(this: NewCssValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: NewCssValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: NewCssValidationView, document: Document): Node {.base, discardable.}
method view*(this: NewCssValidationView): string {.discardable.}
method getTransformInfoInterface*(this: NewCssValidationView): TransformInfoInterface {.discardable.}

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
proc initFieldsNewCssValidationView(this: NewCssValidationView) =
    this.logUtilOfNewCssValidationView = LogUtil.getInstance()
    discard

proc initNewCssValidationView*(this: NewCssValidationView, transformInfoInterface: TransformInfoInterface) =
        initCssCustomizerView(this, transformInfoInterface)
        this.initFieldsNewCssValidationView()
        this.styleValidationInterface = newCssStyleValidation()

proc newNewCssValidationView*(transformInfoInterface: TransformInfoInterface): NewCssValidationView =
    result = jnewNamed(NewCssValidationView(), "views.business.context.modules.storefront.customizer.includes.style.css.template.retail.NewCssValidationView")
    initNewCssValidationView(result, transformInfoInterface)

method toXmlDoc*(this: NewCssValidationView): Document {.discardable.} =
        return nil

method isValid*(this: NewCssValidationView): bool {.base, discardable.} =
        try:
            block:
                CustomizerUtil.getInstance().insert(this.getTransformInfoInterface(), DomNodeInterface(JObject(this.styleValidationInterface)))
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfNewCssValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: NewCssValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.styleValidationInterface.validationInfo())
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfNewCssValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: NewCssValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: NewCssValidationView, document: Document): Node {.base, discardable.} =
        return nil

method view*(this: NewCssValidationView): string {.discardable.} =
        return ValidationOnlyTempUtil.getInstance().view(this)

method getTransformInfoInterface*(this: NewCssValidationView): TransformInfoInterface {.discardable.} =
        return procCall(CssCustomizerView(this).getTransformInfoInterface())

when declared(newNewCssValidationViewHook1):
    newNewCssValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): CssCustomizerView = newNewCssValidationView(transformInfoInterface)


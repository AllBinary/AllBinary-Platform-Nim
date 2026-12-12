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
# package views.business.context.modules.storefront.customizer.bodies.generic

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
import views/business/context/modules/storefront/customizer/bodies/generic/GenericBodyCustomizerView as GenericBodyCustomizerViewModule
export GenericBodyCustomizerViewModule

type
    EditGenericBodyValidationView* = ref object of GenericBodyCustomizerView
        logUtilOfEditGenericBodyValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: EditGenericBodyValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: EditGenericBodyValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: EditGenericBodyValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: EditGenericBodyValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: EditGenericBodyValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newEditGenericBodyValidationView*(transformInfoInterface: TransformInfoInterface): EditGenericBodyValidationView
proc initEditGenericBodyValidationView*(this: EditGenericBodyValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: EditGenericBodyValidationView): bool {.base, discardable.}
method validationInfo*(this: EditGenericBodyValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: EditGenericBodyValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: EditGenericBodyValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: EditGenericBodyValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/template/customizer/bodies/GenericBodyValidation as GenericBodyValidationModule
export GenericBodyValidationModule
import views/business/context/modules/storefront/customizer/CustomizerUtil as CustomizerUtilModule
export CustomizerUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsEditGenericBodyValidationView(this: EditGenericBodyValidationView) =
    this.logUtilOfEditGenericBodyValidationView = LogUtil.getInstance()
    discard

proc initEditGenericBodyValidationView*(this: EditGenericBodyValidationView, transformInfoInterface: TransformInfoInterface) =
        initGenericBodyCustomizerView(this, transformInfoInterface)
        this.initFieldsEditGenericBodyValidationView()

proc newEditGenericBodyValidationView*(transformInfoInterface: TransformInfoInterface): EditGenericBodyValidationView =
    result = jnewNamed(EditGenericBodyValidationView(), "views.business.context.modules.storefront.customizer.bodies.generic.EditGenericBodyValidationView")
    initEditGenericBodyValidationView(result, transformInfoInterface)

method isValid*(this: EditGenericBodyValidationView): bool {.base, discardable.} =
        try:
            var document: Document = CustomizerUtil.getInstance().getViewDataForComponentsInObjectConfig(this.getTransformInfoInterface())
            this.body = newGenericBodyValidation(document)
            var isValid: bool = jUnboxBoolean(this.body.isValid())
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfEditGenericBodyValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: EditGenericBodyValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.body.validationInfo())
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfEditGenericBodyValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: EditGenericBodyValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: EditGenericBodyValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: EditGenericBodyValidationView): TransformInfoInterface {.discardable.} =
        return procCall(GenericBodyCustomizerView(this).getTransformInfoInterface())

when declared(newEditGenericBodyValidationViewHook1):
    newEditGenericBodyValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): GenericBodyCustomizerView = newEditGenericBodyValidationView(transformInfoInterface)


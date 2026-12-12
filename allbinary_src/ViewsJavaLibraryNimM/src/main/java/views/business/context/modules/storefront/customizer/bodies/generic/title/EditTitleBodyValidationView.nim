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
# package views.business.context.modules.storefront.customizer.bodies.generic.title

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
import views/business/context/modules/storefront/customizer/bodies/generic/title/TitleBodyCustomizerView as TitleBodyCustomizerViewModule
export TitleBodyCustomizerViewModule

type
    EditTitleBodyValidationView* = ref object of TitleBodyCustomizerView
        logUtilOfEditTitleBodyValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: EditTitleBodyValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: EditTitleBodyValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: EditTitleBodyValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: EditTitleBodyValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: EditTitleBodyValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newEditTitleBodyValidationView*(transformInfoInterface: TransformInfoInterface): EditTitleBodyValidationView
proc initEditTitleBodyValidationView*(this: EditTitleBodyValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: EditTitleBodyValidationView): bool {.base, discardable.}
method validationInfo*(this: EditTitleBodyValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: EditTitleBodyValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: EditTitleBodyValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: EditTitleBodyValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/template/customizer/bodies/title/TitleBodyValidation as TitleBodyValidationModule
export TitleBodyValidationModule
import views/business/context/modules/storefront/customizer/CustomizerUtil as CustomizerUtilModule
export CustomizerUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsEditTitleBodyValidationView(this: EditTitleBodyValidationView) =
    this.logUtilOfEditTitleBodyValidationView = LogUtil.getInstance()
    discard

proc initEditTitleBodyValidationView*(this: EditTitleBodyValidationView, transformInfoInterface: TransformInfoInterface) =
        initTitleBodyCustomizerView(this, transformInfoInterface)
        this.initFieldsEditTitleBodyValidationView()

proc newEditTitleBodyValidationView*(transformInfoInterface: TransformInfoInterface): EditTitleBodyValidationView =
    result = jnewNamed(EditTitleBodyValidationView(), "views.business.context.modules.storefront.customizer.bodies.generic.title.EditTitleBodyValidationView")
    initEditTitleBodyValidationView(result, transformInfoInterface)

method isValid*(this: EditTitleBodyValidationView): bool {.base, discardable.} =
        try:
            var document: Document = CustomizerUtil.getInstance().getViewDataForComponentsInObjectConfig(this.getTransformInfoInterface())
            this.titleBody = newTitleBodyValidation(document)
            var isValid: bool = jUnboxBoolean(this.titleBody.isValid())
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfEditTitleBodyValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: EditTitleBodyValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.titleBody.validationInfo())
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfEditTitleBodyValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: EditTitleBodyValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: EditTitleBodyValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: EditTitleBodyValidationView): TransformInfoInterface {.discardable.} =
        return procCall(TitleBodyCustomizerView(this).getTransformInfoInterface())

when declared(newEditTitleBodyValidationViewHook1):
    newEditTitleBodyValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): TitleBodyCustomizerView = newEditTitleBodyValidationView(transformInfoInterface)


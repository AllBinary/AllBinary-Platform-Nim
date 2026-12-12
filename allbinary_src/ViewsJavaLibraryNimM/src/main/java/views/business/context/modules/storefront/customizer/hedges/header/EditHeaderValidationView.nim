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
# package views.business.context.modules.storefront.customizer.hedges.header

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
import views/business/context/modules/storefront/customizer/hedges/header/TopBarView as TopBarViewModule
export TopBarViewModule

type
    EditHeaderValidationView* = ref object of TopBarView
        logUtilOfEditHeaderValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: EditHeaderValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: EditHeaderValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: EditHeaderValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: EditHeaderValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: EditHeaderValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newEditHeaderValidationView*(transformInfoInterface: TransformInfoInterface): EditHeaderValidationView
proc initEditHeaderValidationView*(this: EditHeaderValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: EditHeaderValidationView): bool {.base, discardable.}
method validationInfo*(this: EditHeaderValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: EditHeaderValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: EditHeaderValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: EditHeaderValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/template/customizer/hedges/heading/HeadingValidation as HeadingValidationModule
export HeadingValidationModule
import views/business/context/modules/storefront/customizer/CustomizerUtil as CustomizerUtilModule
export CustomizerUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsEditHeaderValidationView(this: EditHeaderValidationView) =
    this.logUtilOfEditHeaderValidationView = LogUtil.getInstance()
    discard

proc initEditHeaderValidationView*(this: EditHeaderValidationView, transformInfoInterface: TransformInfoInterface) =
        initTopBarView(this, transformInfoInterface)
        this.initFieldsEditHeaderValidationView()

proc newEditHeaderValidationView*(transformInfoInterface: TransformInfoInterface): EditHeaderValidationView =
    result = jnewNamed(EditHeaderValidationView(), "views.business.context.modules.storefront.customizer.hedges.header.EditHeaderValidationView")
    initEditHeaderValidationView(result, transformInfoInterface)

method isValid*(this: EditHeaderValidationView): bool {.base, discardable.} =
        try:
            this.heading = newHeadingValidation(CustomizerUtil.getInstance().getViewDataForComponentsInObjectConfig(this.getTransformInfoInterface()))
            var isValid: bool = jUnboxBoolean(this.heading.isValid())
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfEditHeaderValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: EditHeaderValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.heading.validationInfo())
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfEditHeaderValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: EditHeaderValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: EditHeaderValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: EditHeaderValidationView): TransformInfoInterface {.discardable.} =
        return procCall(TopBarView(this).getTransformInfoInterface())

when declared(newEditHeaderValidationViewHook1):
    newEditHeaderValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): TopBarView = newEditHeaderValidationView(transformInfoInterface)


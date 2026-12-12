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
# package views.admin.customizers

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
import views/admin/customizers/CustomizersView as CustomizersViewModule
export CustomizersViewModule

type
    CustomizersValidationView* = ref object of CustomizersView
        logUtilOfCustomizersValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: CustomizersValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: CustomizersValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: CustomizersValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: CustomizersValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: CustomizersValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newCustomizersValidationView*(transformInfoInterface: TransformInfoInterface): CustomizersValidationView
proc initCustomizersValidationView*(this: CustomizersValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: CustomizersValidationView): bool {.base, discardable.}
method validationInfo*(this: CustomizersValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: CustomizersValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: CustomizersValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: CustomizersValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCustomizersValidationView(this: CustomizersValidationView) =
    this.logUtilOfCustomizersValidationView = LogUtil.getInstance()
    discard

proc initCustomizersValidationView*(this: CustomizersValidationView, transformInfoInterface: TransformInfoInterface) =
        initCustomizersView(this, transformInfoInterface)
        this.initFieldsCustomizersValidationView()

proc newCustomizersValidationView*(transformInfoInterface: TransformInfoInterface): CustomizersValidationView =
    result = jnewNamed(CustomizersValidationView(), "views.admin.customizers.CustomizersValidationView")
    initCustomizersValidationView(result, transformInfoInterface)

method isValid*(this: CustomizersValidationView): bool {.base, discardable.} =
        try:
            if this.customizersVector.size() > 0:
                return true
            else:
                return false
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfCustomizersValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: CustomizersValidationView): string {.base, discardable.} =
        try:
            return "No Customizers"
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfCustomizersValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: CustomizersValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: CustomizersValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: CustomizersValidationView): TransformInfoInterface {.discardable.} =
        return procCall(CustomizersView(this).getTransformInfoInterface())

when declared(newCustomizersValidationViewHook1):
    newCustomizersValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): CustomizersView = newCustomizersValidationView(transformInfoInterface)


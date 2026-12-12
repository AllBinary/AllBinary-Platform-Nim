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
# package views.business.context.modules.storefront.customizer.includes.meta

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
import views/business/context/modules/storefront/customizer/includes/meta/MetaView as MetaViewModule
export MetaViewModule

type
    EditMetaValidationView* = ref object of MetaView
        logUtilOfEditMetaValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: EditMetaValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: EditMetaValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: EditMetaValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: EditMetaValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: EditMetaValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newEditMetaValidationView*(transformInfoInterface: TransformInfoInterface): EditMetaValidationView
proc initEditMetaValidationView*(this: EditMetaValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: EditMetaValidationView): bool {.base, discardable.}
method validationInfo*(this: EditMetaValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: EditMetaValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: EditMetaValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: EditMetaValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsEditMetaValidationView(this: EditMetaValidationView) =
    this.logUtilOfEditMetaValidationView = LogUtil.getInstance()
    discard

proc initEditMetaValidationView*(this: EditMetaValidationView, transformInfoInterface: TransformInfoInterface) =
        initMetaView(this, transformInfoInterface)
        this.initFieldsEditMetaValidationView()

proc newEditMetaValidationView*(transformInfoInterface: TransformInfoInterface): EditMetaValidationView =
    result = jnewNamed(EditMetaValidationView(), "views.business.context.modules.storefront.customizer.includes.meta.EditMetaValidationView")
    initEditMetaValidationView(result, transformInfoInterface)

method isValid*(this: EditMetaValidationView): bool {.base, discardable.} =
        try:
            var isValid: bool = true
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfEditMetaValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: EditMetaValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfEditMetaValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: EditMetaValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: EditMetaValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: EditMetaValidationView): TransformInfoInterface {.discardable.} =
        return procCall(MetaView(this).getTransformInfoInterface())

when declared(newEditMetaValidationViewHook1):
    newEditMetaValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): MetaView = newEditMetaValidationView(transformInfoInterface)


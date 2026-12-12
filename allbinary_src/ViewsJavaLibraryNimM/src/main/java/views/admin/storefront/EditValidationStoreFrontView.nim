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
# package views.admin.storefront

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
import views/admin/storefront/StoreFrontComponent as StoreFrontComponentModule
export StoreFrontComponentModule

type
    EditValidationStoreFrontView* = ref object of StoreFrontComponent
        logUtilOfEditValidationStoreFrontView*: LogUtil

converter jAsValidationComponentInterface*(value: EditValidationStoreFrontView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: EditValidationStoreFrontView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: EditValidationStoreFrontView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: EditValidationStoreFrontView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: EditValidationStoreFrontView): ValidationInterface = cast[ValidationInterface](value)
proc newEditValidationStoreFrontView*(transformInfoInterface: TransformInfoInterface): EditValidationStoreFrontView
proc initEditValidationStoreFrontView*(this: EditValidationStoreFrontView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: EditValidationStoreFrontView): bool {.base, discardable.}
method validationInfo*(this: EditValidationStoreFrontView): string {.base, discardable.}
method toValidationInfoDoc*(this: EditValidationStoreFrontView): Document {.base, discardable.}
method toValidationInfoNode*(this: EditValidationStoreFrontView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: EditValidationStoreFrontView): TransformInfoInterface {.discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsEditValidationStoreFrontView(this: EditValidationStoreFrontView) =
    this.logUtilOfEditValidationStoreFrontView = LogUtil.getInstance()
    discard

proc initEditValidationStoreFrontView*(this: EditValidationStoreFrontView, transformInfoInterface: TransformInfoInterface) =
        initStoreFrontComponent(this, transformInfoInterface)
        this.initFieldsEditValidationStoreFrontView()

proc newEditValidationStoreFrontView*(transformInfoInterface: TransformInfoInterface): EditValidationStoreFrontView =
    result = jnewNamed(EditValidationStoreFrontView(), "views.admin.storefront.EditValidationStoreFrontView")
    initEditValidationStoreFrontView(result, transformInfoInterface)

method isValid*(this: EditValidationStoreFrontView): bool {.base, discardable.} =
        try:
            var valid: bool = true
            if this.newStoreFrontInterface.isNameValid() == false:
                valid = false
            if (jIsNil(StoreFrontFactory.getInstance(this.newStoreFrontInterface.getName()))):
                valid = false
            this.newStoreFrontInterface = StoreFrontFactory.getInstance(this.newStoreFrontInterface.getName())
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfEditValidationStoreFrontView.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: EditValidationStoreFrontView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            if this.newStoreFrontInterface.isNameValid() == false:
                stringBuffer.append(this.newStoreFrontInterface.nameValidationInfo())
            if (jIsNil(StoreFrontFactory.getInstance(this.newStoreFrontInterface.getName()))):
                stringBuffer.append(jstr(this.newStoreFrontInterface) & jstr(" does not exist.<br>"))
            return "Unkown Error"
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfEditValidationStoreFrontView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: EditValidationStoreFrontView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: EditValidationStoreFrontView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: EditValidationStoreFrontView): TransformInfoInterface {.discardable.} =
        return procCall(StoreFrontComponent(this).getTransformInfoInterface())

when declared(newEditValidationStoreFrontViewHook1):
    newEditValidationStoreFrontViewHook1 = proc (transformInfoInterface: TransformInfoInterface): StoreFrontComponent = newEditValidationStoreFrontView(transformInfoInterface)


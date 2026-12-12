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
    DeleteValidationStoreFrontView* = ref object of StoreFrontComponent
        logUtilOfDeleteValidationStoreFrontView*: LogUtil

converter jAsValidationComponentInterface*(value: DeleteValidationStoreFrontView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: DeleteValidationStoreFrontView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: DeleteValidationStoreFrontView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: DeleteValidationStoreFrontView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: DeleteValidationStoreFrontView): ValidationInterface = cast[ValidationInterface](value)
proc newDeleteValidationStoreFrontView*(transformInfoInterface: TransformInfoInterface): DeleteValidationStoreFrontView
proc initDeleteValidationStoreFrontView*(this: DeleteValidationStoreFrontView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: DeleteValidationStoreFrontView): bool {.base, discardable.}
method validationInfo*(this: DeleteValidationStoreFrontView): string {.base, discardable.}
method toValidationInfoDoc*(this: DeleteValidationStoreFrontView): Document {.base, discardable.}
method toValidationInfoNode*(this: DeleteValidationStoreFrontView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: DeleteValidationStoreFrontView): TransformInfoInterface {.discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsDeleteValidationStoreFrontView(this: DeleteValidationStoreFrontView) =
    this.logUtilOfDeleteValidationStoreFrontView = LogUtil.getInstance()
    discard

proc initDeleteValidationStoreFrontView*(this: DeleteValidationStoreFrontView, transformInfoInterface: TransformInfoInterface) =
        initStoreFrontComponent(this, transformInfoInterface)
        this.initFieldsDeleteValidationStoreFrontView()

proc newDeleteValidationStoreFrontView*(transformInfoInterface: TransformInfoInterface): DeleteValidationStoreFrontView =
    result = jnewNamed(DeleteValidationStoreFrontView(), "views.admin.storefront.DeleteValidationStoreFrontView")
    initDeleteValidationStoreFrontView(result, transformInfoInterface)

method isValid*(this: DeleteValidationStoreFrontView): bool {.base, discardable.} =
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
                this.logUtilOfDeleteValidationStoreFrontView.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: DeleteValidationStoreFrontView): string {.base, discardable.} =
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
                this.logUtilOfDeleteValidationStoreFrontView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: DeleteValidationStoreFrontView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: DeleteValidationStoreFrontView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: DeleteValidationStoreFrontView): TransformInfoInterface {.discardable.} =
        return procCall(StoreFrontComponent(this).getTransformInfoInterface())

when declared(newDeleteValidationStoreFrontViewHook1):
    newDeleteValidationStoreFrontViewHook1 = proc (transformInfoInterface: TransformInfoInterface): StoreFrontComponent = newDeleteValidationStoreFrontView(transformInfoInterface)


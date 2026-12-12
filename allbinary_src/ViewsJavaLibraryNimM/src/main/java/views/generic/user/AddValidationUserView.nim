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
# package views.generic.user

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule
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
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    AddValidationUserView* = ref object of HttpStoreComponentView
        logUtilOfAddValidationUserView*: LogUtil
        user*: UserInterface

converter jAsValidationComponentInterface*(value: AddValidationUserView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: AddValidationUserView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: AddValidationUserView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: AddValidationUserView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: AddValidationUserView): ValidationInterface = cast[ValidationInterface](value)
proc newAddValidationUserView*(transformInfoInterface: TransformInfoInterface): AddValidationUserView
proc initAddValidationUserView*(this: AddValidationUserView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: AddValidationUserView): bool {.base, discardable.}
method validationInfo*(this: AddValidationUserView): string {.base, discardable.}
method toValidationInfoDoc*(this: AddValidationUserView): Document {.base, discardable.}
method toValidationInfoNode*(this: AddValidationUserView, document: Document): Node {.base, discardable.}
method view*(this: AddValidationUserView): string {.discardable.}
method getTransformInfoInterface*(this: AddValidationUserView): TransformInfoInterface {.discardable.}

import org/allbinary/business/user/NewUserFactory as NewUserFactoryModule
export NewUserFactoryModule
import org/allbinary/data/tables/user/UserEntityFactory as UserEntityFactoryModule
export UserEntityFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import views/ValidationOnlyTempUtil as ValidationOnlyTempUtilModule
export ValidationOnlyTempUtilModule


# Java field initializers run after the base initializer
proc initFieldsAddValidationUserView(this: AddValidationUserView) =
    this.logUtilOfAddValidationUserView = LogUtil.getInstance()
    
    discard

proc initAddValidationUserView*(this: AddValidationUserView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsAddValidationUserView()
        this.user = NewUserFactory.getInstance(transformInfoInterface)

proc newAddValidationUserView*(transformInfoInterface: TransformInfoInterface): AddValidationUserView =
    result = jnewNamed(AddValidationUserView(), "views.generic.user.AddValidationUserView")
    initAddValidationUserView(result, transformInfoInterface)

method isValid*(this: AddValidationUserView): bool {.base, discardable.} =
        try:
            if (not jIsNil(UserEntityFactory.getInstance().getUser(this.user.getUserName()))):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfAddValidationUserView.putF("User already in existance.", this, this.commonStrings.IS_VALID)
                return false
            if this.user.isValid() == false:
                return false
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfAddValidationUserView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: AddValidationUserView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            if (not jIsNil(UserEntityFactory.getInstance().getUser(this.user.getUserName()))):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfAddValidationUserView.putF("User already exists", this, "validationInfo()")
                stringBuffer.append("The User Name you selected is already in use.<br/>  Please select another User Name.<br />")
            if this.user.isValid() == false:
                stringBuffer.append(this.user.validationInfo())
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfAddValidationUserView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: AddValidationUserView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: AddValidationUserView, document: Document): Node {.base, discardable.} =
        return nil

method view*(this: AddValidationUserView): string {.discardable.} =
        return ValidationOnlyTempUtil.getInstance().view(this)

method getTransformInfoInterface*(this: AddValidationUserView): TransformInfoInterface {.discardable.} =
        return procCall(HttpStoreComponentView(this).getTransformInfoInterface())

when declared(newAddValidationUserViewHook1):
    newAddValidationUserViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newAddValidationUserView(transformInfoInterface)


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
import views/generic/user/UserView as UserViewModule
export UserViewModule

type
    EditValidationView* = ref object of UserView
        logUtilOfEditValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: EditValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: EditValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: EditValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: EditValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: EditValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newEditValidationView*(transformInfoInterface: TransformInfoInterface): EditValidationView
proc initEditValidationView*(this: EditValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: EditValidationView): bool {.base, discardable.}
method validationInfo*(this: EditValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: EditValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: EditValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: EditValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/business/user/username/UserName as UserNameModule
export UserNameModule
import org/allbinary/data/tables/user/UserEntityFactory as UserEntityFactoryModule
export UserEntityFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsEditValidationView(this: EditValidationView) =
    this.logUtilOfEditValidationView = LogUtil.getInstance()
    discard

proc initEditValidationView*(this: EditValidationView, transformInfoInterface: TransformInfoInterface) =
        initUserView(this, transformInfoInterface)
        this.initFieldsEditValidationView()

proc newEditValidationView*(transformInfoInterface: TransformInfoInterface): EditValidationView =
    result = jnewNamed(EditValidationView(), "views.generic.user.EditValidationView")
    initEditValidationView(result, transformInfoInterface)

method isValid*(this: EditValidationView): bool {.base, discardable.} =
        try:
            if UserName.getInstance().isValid(this.getWeblisketSession().getUserName()) == false:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfEditValidationView.putF("Failed to validate username", this, this.commonStrings.IS_VALID)
                return false
            this.user = UserEntityFactory.getInstance().getUser(this.getWeblisketSession().getUserName())
            if (jIsNil(this.user)):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfEditValidationView.putF("User does not exist", this, this.commonStrings.IS_VALID)
                return false
            if this.user.isValid() == false:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfEditValidationView.putF("User exists but is invalid - Probably manually modified", this, this.commonStrings.IS_VALID)
                return false
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfEditValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: EditValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            if UserName.getInstance().isValid(this.getWeblisketSession().getUserName()) == false:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfEditValidationView.putF("Failed to validate username", this, "validationInfo()")
                stringBuffer.append("Session User Name is not valid - Your session data has been logged!")
            if (jIsNil(this.user)):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfEditValidationView.putF("User does not exist", this, this.commonStrings.IS_VALID)
                stringBuffer.append("User profile does not exist - Your session data has been logged!")
            if this.user.isValid() == false:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfEditValidationView.putF("User exists but is invalid - Probably manually modified", this, this.commonStrings.IS_VALID)
                stringBuffer.append(this.user.validationInfo())
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfEditValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: EditValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: EditValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: EditValidationView): TransformInfoInterface {.discardable.} =
        return procCall(UserView(this).getTransformInfoInterface())

when declared(newEditValidationViewHook1):
    newEditValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): UserView = newEditValidationView(transformInfoInterface)


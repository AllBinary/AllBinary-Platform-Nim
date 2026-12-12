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
# package views.admin.user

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
import views/admin/user/UserView as UserViewModule
export UserViewModule

type
    NewUserView* = ref object of UserView
        logUtilOfNewUserView*: LogUtil

converter jAsValidationComponentInterface*(value: NewUserView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: NewUserView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: NewUserView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: NewUserView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: NewUserView): ValidationInterface = cast[ValidationInterface](value)
proc newNewUserView*(transformInfoInterface: TransformInfoInterface): NewUserView
proc initNewUserView*(this: NewUserView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: NewUserView): bool {.base, discardable.}
method validationInfo*(this: NewUserView): string {.base, discardable.}
method toValidationInfoDoc*(this: NewUserView): Document {.base, discardable.}
method toValidationInfoNode*(this: NewUserView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: NewUserView): TransformInfoInterface {.discardable.}

import org/allbinary/business/user/NewUserFactory as NewUserFactoryModule
export NewUserFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsNewUserView(this: NewUserView) =
    this.logUtilOfNewUserView = LogUtil.getInstance()
    discard

proc initNewUserView*(this: NewUserView, transformInfoInterface: TransformInfoInterface) =
        initUserView(this, transformInfoInterface)
        this.initFieldsNewUserView()
        this.user = NewUserFactory.getInstance()

proc newNewUserView*(transformInfoInterface: TransformInfoInterface): NewUserView =
    result = jnewNamed(NewUserView(), "views.admin.user.NewUserView")
    initNewUserView(result, transformInfoInterface)

method isValid*(this: NewUserView): bool {.base, discardable.} =
        try:
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfNewUserView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: NewUserView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Please Contact Administrator")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfNewUserView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: NewUserView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: NewUserView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: NewUserView): TransformInfoInterface {.discardable.} =
        return procCall(UserView(this).getTransformInfoInterface())

when declared(newNewUserViewHook1):
    newNewUserViewHook1 = proc (transformInfoInterface: TransformInfoInterface): UserView = newNewUserView(transformInfoInterface)


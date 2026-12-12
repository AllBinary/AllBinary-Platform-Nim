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
    UpdateValidationUserView* = ref object of HttpStoreComponentView
        logUtilOfUpdateValidationUserView*: LogUtil
        user*: UserInterface

converter jAsValidationComponentInterface*(value: UpdateValidationUserView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: UpdateValidationUserView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: UpdateValidationUserView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: UpdateValidationUserView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: UpdateValidationUserView): ValidationInterface = cast[ValidationInterface](value)
proc newUpdateValidationUserView*(transformInfoInterface: TransformInfoInterface): UpdateValidationUserView
proc initUpdateValidationUserView*(this: UpdateValidationUserView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: UpdateValidationUserView): bool {.base, discardable.}
method validationInfo*(this: UpdateValidationUserView): string {.base, discardable.}
method toValidationInfoDoc*(this: UpdateValidationUserView): Document {.base, discardable.}
method toValidationInfoNode*(this: UpdateValidationUserView, document: Document): Node {.base, discardable.}
method view*(this: UpdateValidationUserView): string {.discardable.}
method getTransformInfoInterface*(this: UpdateValidationUserView): TransformInfoInterface {.discardable.}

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
proc initFieldsUpdateValidationUserView(this: UpdateValidationUserView) =
    this.logUtilOfUpdateValidationUserView = LogUtil.getInstance()
    
    discard

proc initUpdateValidationUserView*(this: UpdateValidationUserView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsUpdateValidationUserView()
        this.user = NewUserFactory.getInstance(transformInfoInterface)

proc newUpdateValidationUserView*(transformInfoInterface: TransformInfoInterface): UpdateValidationUserView =
    result = jnewNamed(UpdateValidationUserView(), "views.generic.user.UpdateValidationUserView")
    initUpdateValidationUserView(result, transformInfoInterface)

method isValid*(this: UpdateValidationUserView): bool {.base, discardable.} =
        try:
            if (jIsNil(UserEntityFactory.getInstance().getUser(this.user.getUserName()))):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfUpdateValidationUserView.putF("User does not exist", this, this.commonStrings.IS_VALID)
                return false
            if this.user.isValid() == false:
                return false
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfUpdateValidationUserView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: UpdateValidationUserView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            if (jIsNil(UserEntityFactory.getInstance().getUser(this.user.getUserName()))):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfUpdateValidationUserView.putF("User does not exist", this, "validationInfo()")
                stringBuffer.append("Unable to update user that does not exist.<br />")
            if this.user.isValid() == false:
                stringBuffer.append(this.user.validationInfo())
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfUpdateValidationUserView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: UpdateValidationUserView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: UpdateValidationUserView, document: Document): Node {.base, discardable.} =
        return nil

method view*(this: UpdateValidationUserView): string {.discardable.} =
        return ValidationOnlyTempUtil.getInstance().view(this)

method getTransformInfoInterface*(this: UpdateValidationUserView): TransformInfoInterface {.discardable.} =
        return procCall(HttpStoreComponentView(this).getTransformInfoInterface())

when declared(newUpdateValidationUserViewHook1):
    newUpdateValidationUserViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newUpdateValidationUserView(transformInfoInterface)


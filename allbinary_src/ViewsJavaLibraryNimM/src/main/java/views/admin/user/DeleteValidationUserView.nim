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
import java/util/HashMap as HashMapModule
export HashMapModule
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
    DeleteValidationUserView* = ref object of UserView
        logUtilOfDeleteValidationUserView*: LogUtil
        userName*: string

converter jAsValidationComponentInterface*(value: DeleteValidationUserView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: DeleteValidationUserView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: DeleteValidationUserView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: DeleteValidationUserView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: DeleteValidationUserView): ValidationInterface = cast[ValidationInterface](value)
proc newDeleteValidationUserView*(transformInfoInterface: TransformInfoInterface): DeleteValidationUserView
proc initDeleteValidationUserView*(this: DeleteValidationUserView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: DeleteValidationUserView): bool {.base, discardable.}
method validationInfo*(this: DeleteValidationUserView): string {.base, discardable.}
method toValidationInfoDoc*(this: DeleteValidationUserView): Document {.base, discardable.}
method toValidationInfoNode*(this: DeleteValidationUserView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: DeleteValidationUserView): TransformInfoInterface {.discardable.}

import org/allbinary/business/user/username/UserName as UserNameModule
export UserNameModule
import org/allbinary/data/tables/user/UserEntityFactory as UserEntityFactoryModule
export UserEntityFactoryModule
import org/allbinary/logic/communication/http/request/RequestParams as RequestParamsModule
export RequestParamsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsDeleteValidationUserView(this: DeleteValidationUserView) =
    this.logUtilOfDeleteValidationUserView = LogUtil.getInstance()
    
    discard

proc initDeleteValidationUserView*(this: DeleteValidationUserView, transformInfoInterface: TransformInfoInterface) =
        initUserView(this, transformInfoInterface)
        this.initFieldsDeleteValidationUserView()
        var httpServletRequest: HttpServletRequest = HttpServletRequest(JObject(this.getPageContext().getRequest()))
        var hashMap: HashMap = newRequestParams(httpServletRequest).toHashMap()
        this.userName = newUserName(hashMap).get()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfDeleteValidationUserView.putF(jstr("User Name: ") & jstr(this.userName), this, this.commonStrings.CONSTRUCTOR)

proc newDeleteValidationUserView*(transformInfoInterface: TransformInfoInterface): DeleteValidationUserView =
    result = jnewNamed(DeleteValidationUserView(), "views.admin.user.DeleteValidationUserView")
    initDeleteValidationUserView(result, transformInfoInterface)

method isValid*(this: DeleteValidationUserView): bool {.base, discardable.} =
        try:
            if UserName.getInstance().isValid(this.userName) == true:
                this.user = UserEntityFactory.getInstance().getUser(this.userName)
                if (jIsNil(this.user)):
                    return false
            else:
                return false
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfDeleteValidationUserView.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: DeleteValidationUserView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            if UserName.getInstance().isValid(this.userName) == true:
                this.user = UserEntityFactory.getInstance().getUser(this.userName)
                if (jIsNil(this.user)):
                    stringBuffer.append("User does not exist.<br />")
            else:
                stringBuffer.append("User Name is not valid.<br />")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfDeleteValidationUserView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: DeleteValidationUserView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: DeleteValidationUserView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: DeleteValidationUserView): TransformInfoInterface {.discardable.} =
        return procCall(UserView(this).getTransformInfoInterface())

when declared(newDeleteValidationUserViewHook1):
    newDeleteValidationUserViewHook1 = proc (transformInfoInterface: TransformInfoInterface): UserView = newDeleteValidationUserView(transformInfoInterface)


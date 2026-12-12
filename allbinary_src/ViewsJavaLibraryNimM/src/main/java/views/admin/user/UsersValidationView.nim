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
import views/admin/user/UsersView as UsersViewModule
export UsersViewModule

type
    UsersValidationView* = ref object of UsersView
        logUtilOfUsersValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: UsersValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: UsersValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: UsersValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: UsersValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: UsersValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newUsersValidationView*(transformInfoInterface: TransformInfoInterface): UsersValidationView
proc initUsersValidationView*(this: UsersValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: UsersValidationView): bool {.base, discardable.}
method validationInfo*(this: UsersValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: UsersValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: UsersValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: UsersValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/business/user/role/UserRole as UserRoleModule
export UserRoleModule
import org/allbinary/business/user/role/UserRoleB as UserRoleBModule
export UserRoleBModule
import org/allbinary/business/user/role/UserRoleData as UserRoleDataModule
export UserRoleDataModule
import org/allbinary/data/tables/user/UserEntityFactory as UserEntityFactoryModule
export UserEntityFactoryModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsUsersValidationView(this: UsersValidationView) =
    this.logUtilOfUsersValidationView = LogUtil.getInstance()
    discard

proc initUsersValidationView*(this: UsersValidationView, transformInfoInterface: TransformInfoInterface) =
        initUsersView(this, transformInfoInterface)
        this.initFieldsUsersValidationView()
        var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(this.getTransformInfoInterface()))
        var role: string = jCastString(httpTransformInfoInterface.getPropertiesHashMap().get(UserRoleData.NAME.toString()))
        var userRole: UserRole = UserRoleB.getRole(role)
        this.userVector = UserEntityFactory.getInstance().getUsersWithRole(userRole)

proc newUsersValidationView*(transformInfoInterface: TransformInfoInterface): UsersValidationView =
    result = jnewNamed(UsersValidationView(), "views.admin.user.UsersValidationView")
    initUsersValidationView(result, transformInfoInterface)

method isValid*(this: UsersValidationView): bool {.base, discardable.} =
        try:
            if this.userVector.size() > 0:
                return true
            else:
                return false
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfUsersValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: UsersValidationView): string {.base, discardable.} =
        try:
            return "No Users"
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfUsersValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: UsersValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: UsersValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: UsersValidationView): TransformInfoInterface {.discardable.} =
        return procCall(UsersView(this).getTransformInfoInterface())

when declared(newUsersValidationViewHook1):
    newUsersValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): UsersView = newUsersValidationView(transformInfoInterface)


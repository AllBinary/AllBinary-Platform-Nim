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
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    UserView* = ref object of HttpStoreComponentView
        logUtilOfUserView*: LogUtil
        user*: UserInterface

proc newUserView*(transformInfoInterface: TransformInfoInterface): UserView
proc initUserView*(this: UserView, transformInfoInterface: TransformInfoInterface)
method addDomNodeInterfaces*(this: UserView) {.base.}
method view*(this: UserView): string {.discardable.}

import org/allbinary/business/user/UserDomNode as UserDomNodeModule
export UserDomNodeModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsUserView(this: UserView) =
    this.logUtilOfUserView = LogUtil.getInstance()
    
    discard

proc initUserView*(this: UserView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsUserView()

proc newUserView*(transformInfoInterface: TransformInfoInterface): UserView =
    result = jnewNamed(UserView(), "views.generic.user.UserView")
    initUserView(result, transformInfoInterface)

method addDomNodeInterfaces*(this: UserView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(newUserDomNode(this.user))))

method view*(this: UserView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfUserView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newUserViewHook1):
    newUserViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newUserView(transformInfoInterface)


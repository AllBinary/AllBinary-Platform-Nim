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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    UsersView* = ref object of HttpStoreComponentView
        logUtilOfUsersView*: LogUtil
        userVector*: BasicArrayList

converter jAsDomNodeInterface*(value: UsersView): DomNodeInterface = cast[DomNodeInterface](value)
proc newUsersView*(transformInfoInterface: TransformInfoInterface): UsersView
proc initUsersView*(this: UsersView, transformInfoInterface: TransformInfoInterface)
method toXmlNode*(this: UsersView, document: Document): Node {.base, discardable.}
method addDomNodeInterfaces*(this: UsersView) {.base.}
method view*(this: UsersView): string {.discardable.}

import org/allbinary/business/user/UserDomNode as UserDomNodeModule
export UserDomNodeModule
import org/allbinary/business/user/UsersData as UsersDataModule
export UsersDataModule
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsUsersView(this: UsersView) =
    this.logUtilOfUsersView = LogUtil.getInstance()
    
    discard

proc initUsersView*(this: UsersView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsUsersView()

proc newUsersView*(transformInfoInterface: TransformInfoInterface): UsersView =
    result = jnewNamed(UsersView(), "views.generic.user.UsersView")
    initUsersView(result, transformInfoInterface)

method toXmlNode*(this: UsersView, document: Document): Node {.base, discardable.} =
        try:
            var usersNode: Node = document.createElement(UsersData.NAME)
            var size: int32 = this.userVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var userInterface: User = User(JObject(this.userVector.get(index)))
                    if (not jIsNil(userInterface)):
                        var node: Node = newUserDomNode(userInterface).toXmlNode(document)
                        usersNode.appendChild(node)
                        discard
                    else:
                        this.logUtilOfUsersView.putF("UserHelper", this, "toXmlNode")
            return usersNode
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR):
                this.logUtilOfUsersView.put(this.commonStrings.FAILURE, this, "toXmlNode", e)
            return nil

method addDomNodeInterfaces*(this: UsersView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))

method view*(this: UsersView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfUsersView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newUsersViewHook1):
    newUsersViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newUsersView(transformInfoInterface)


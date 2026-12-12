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
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    StoreFrontComponent* = ref object of HttpStoreComponentView
        logUtilOfStoreFrontComponent*: LogUtil
        newStoreFrontInterface*: StoreFrontInterface

proc newStoreFrontComponent*(transformInfoInterface: TransformInfoInterface): StoreFrontComponent
proc initStoreFrontComponent*(this: StoreFrontComponent, transformInfoInterface: TransformInfoInterface)
method view*(this: StoreFrontComponent): string {.discardable.}

import org/allbinary/business/context/modules/storefront/StoreFront as StoreFrontModule
export StoreFrontModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsStoreFrontComponent(this: StoreFrontComponent) =
    this.logUtilOfStoreFrontComponent = LogUtil.getInstance()
    
    discard

proc initStoreFrontComponent*(this: StoreFrontComponent, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsStoreFrontComponent()
        this.newStoreFrontInterface = StoreFrontInterface(JObject(newStoreFront(HttpServletRequest(JObject(this.getPageContext().getRequest())))))
        if (jIsNil(this.newStoreFrontInterface.getName())):
            this.newStoreFrontInterface.setName(this.getWeblisketSession().getStoreName())

proc newStoreFrontComponent*(transformInfoInterface: TransformInfoInterface): StoreFrontComponent =
    result = jnewNamed(StoreFrontComponent(), "views.admin.storefront.StoreFrontComponent")
    initStoreFrontComponent(result, transformInfoInterface)

method view*(this: StoreFrontComponent): string {.discardable.} =
        try:
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfStoreFrontComponent.put(this.commonStrings.EXCEPTION, this, "view", e)
            raise e

when declared(newStoreFrontComponentHook1):
    newStoreFrontComponentHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newStoreFrontComponent(transformInfoInterface)


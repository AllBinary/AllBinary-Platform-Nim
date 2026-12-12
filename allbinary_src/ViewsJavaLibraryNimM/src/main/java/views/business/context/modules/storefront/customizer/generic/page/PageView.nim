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
# package views.business.context.modules.storefront.customizer.generic.page

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

#implements DomNodeInterface
type
    PageView* = ref object of HttpStoreComponentView
        logUtilOfPageView*: LogUtil

proc newPageView*(transformInfoInterface: TransformInfoInterface): PageView
proc initPageView*(this: PageView, transformInfoInterface: TransformInfoInterface)
method view*(this: PageView): string {.discardable.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPageView(this: PageView) =
    this.logUtilOfPageView = LogUtil.getInstance()
    discard

proc initPageView*(this: PageView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsPageView()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfPageView.putF(jstr("View Name: ") & jstr(transformInfoInterface.getName()), this, this.commonStrings.CONSTRUCTOR)

proc newPageView*(transformInfoInterface: TransformInfoInterface): PageView =
    result = jnewNamed(PageView(), "views.business.context.modules.storefront.customizer.generic.page.PageView")
    initPageView(result, transformInfoInterface)

method view*(this: PageView): string {.discardable.} =
        try:
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfPageView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newPageViewHook1):
    newPageViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newPageView(transformInfoInterface)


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
# package views.business.context.modules.storefront.customizer.includes.style.theme

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    ThemeCustomizerView* = ref object of HttpStoreComponentView
        logUtilOfThemeCustomizerView*: LogUtil
        validationInterface*: ValidationInterface

proc newThemeCustomizerView*(transformInfoInterface: TransformInfoInterface): ThemeCustomizerView
proc initThemeCustomizerView*(this: ThemeCustomizerView, transformInfoInterface: TransformInfoInterface)
method addDomNodeInterfaces*(this: ThemeCustomizerView) {.base.}
method view*(this: ThemeCustomizerView): string {.discardable.}

import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsThemeCustomizerView(this: ThemeCustomizerView) =
    this.logUtilOfThemeCustomizerView = LogUtil.getInstance()
    
    discard

proc initThemeCustomizerView*(this: ThemeCustomizerView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsThemeCustomizerView()

proc newThemeCustomizerView*(transformInfoInterface: TransformInfoInterface): ThemeCustomizerView =
    result = jnewNamed(ThemeCustomizerView(), "views.business.context.modules.storefront.customizer.includes.style.theme.ThemeCustomizerView")
    initThemeCustomizerView(result, transformInfoInterface)

method addDomNodeInterfaces*(this: ThemeCustomizerView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this.validationInterface)))

method view*(this: ThemeCustomizerView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfThemeCustomizerView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newThemeCustomizerViewHook1):
    newThemeCustomizerViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newThemeCustomizerView(transformInfoInterface)


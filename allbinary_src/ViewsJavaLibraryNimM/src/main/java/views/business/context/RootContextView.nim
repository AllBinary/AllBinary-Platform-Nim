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
# package views.business.context

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/logic/visual/transform/template/TransformTemplateInterface as TransformTemplateInterfaceModule
export TransformTemplateInterfaceModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    RootContextView* = ref object of HttpStoreComponentView
        logUtilOfRootContextView*: LogUtil

converter jAsTransformTemplateInterface*(value: RootContextView): TransformTemplateInterface = cast[TransformTemplateInterface](value)
proc newRootContextView*(transformInfoInterface: TransformInfoInterface): RootContextView
proc initRootContextView*(this: RootContextView, transformInfoInterface: TransformInfoInterface)
method view*(this: RootContextView): string {.discardable.}
method getName*(this: RootContextView): string {.base, discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/visual/transform/TransformFactory as TransformFactoryModule
export TransformFactoryModule
import org/allbinary/logic/visual/transform/TransformInterface as TransformInterfaceModule
export TransformInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfo as TransformInfoModule
export TransformInfoModule
import views/business/context/modules/storefront/customizer/template/objectConfig/NoTemplateTransformInfoObjectConfig as NoTemplateTransformInfoObjectConfigModule
export NoTemplateTransformInfoObjectConfigModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsRootContextView(this: RootContextView) =
    this.logUtilOfRootContextView = LogUtil.getInstance()
    discard

proc initRootContextView*(this: RootContextView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsRootContextView()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfRootContextView.putF(jstr("View Name: ") & jstr(transformInfoInterface.getName()), this, "RootContextView()")

proc newRootContextView*(transformInfoInterface: TransformInfoInterface): RootContextView =
    result = jnewNamed(RootContextView(), "views.business.context.RootContextView")
    initRootContextView(result, transformInfoInterface)

method view*(this: RootContextView): string {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfRootContextView.putF(jstr("View Name: ") & jstr(this.getTransformInfoInterface().getName()), this, "view()")
            var viewName: string = this.getName()
            var componentInterface: TransformInterface = TransformFactory.getInstance().getInstance(this.abeClientInformation, viewName, this.getTransformInfoInterface())
            return componentInterface.view()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfRootContextView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

method getName*(this: RootContextView): string {.base, discardable.} =
        try:
            var objectConfig: NoTemplateTransformInfoObjectConfig = newNoTemplateTransformInfoObjectConfig(this.getTransformInfoInterface(), this.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc())
            var componentsVector: BasicArrayList = objectConfig.getTransforms()
            if componentsVector.size() == 0:
                raise newJException("Exception", "Template View Not Set - No Components")
            if componentsVector.size() > 1:
                raise newJException("Exception", jstr("To Many Root Template Views: ") & jstr(componentsVector.size()))
            var transformInfoInterface: TransformInfo = TransformInfo(JObject(componentsVector.get(0)))
            var viewName: string = transformInfoInterface.getName()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfRootContextView.putF(jstr("Root Template With View Name: ") & jstr(viewName), this, "getName()")
            if StringValidationUtil.getInstance().isEmpty(viewName):
                raise newJException("Exception", "Template View Not Set - No View Name")
            return viewName
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfRootContextView.put(this.commonStrings.EXCEPTION, this, "getName()", e)
            raise e

when declared(newRootContextViewHook1):
    newRootContextViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newRootContextView(transformInfoInterface)


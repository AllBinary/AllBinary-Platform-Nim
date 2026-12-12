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
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    OverrideObjectConfigRootContextView* = ref object of HttpStoreComponentView
        logUtilOfOverrideObjectConfigRootContextView*: LogUtil

proc newOverrideObjectConfigRootContextView*(transformInfoInterface: TransformInfoInterface): OverrideObjectConfigRootContextView
proc initOverrideObjectConfigRootContextView*(this: OverrideObjectConfigRootContextView, transformInfoInterface: TransformInfoInterface)
method view*(this: OverrideObjectConfigRootContextView): string {.discardable.}

import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/TransformFactory as TransformFactoryModule
export TransformFactoryModule
import org/allbinary/logic/visual/transform/TransformInterface as TransformInterfaceModule
export TransformInterfaceModule
import org/allbinary/logic/visual/transform/info/GeneratorTransformInfoData as GeneratorTransformInfoDataModule
export GeneratorTransformInfoDataModule
import org/allbinary/logic/visual/transform/info/RootTransformInfoData as RootTransformInfoDataModule
export RootTransformInfoDataModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttp as TransformInfoHttpModule
export TransformInfoHttpModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigAndManipulatorFactory as TransformInfoObjectConfigAndManipulatorFactoryModule
export TransformInfoObjectConfigAndManipulatorFactoryModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigInterface as TransformInfoObjectConfigInterfaceModule
export TransformInfoObjectConfigInterfaceModule
import org/allbinary/logic/visual/transform/template/TransformTemplateInterface as TransformTemplateInterfaceModule
export TransformTemplateInterfaceModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsOverrideObjectConfigRootContextView(this: OverrideObjectConfigRootContextView) =
    this.logUtilOfOverrideObjectConfigRootContextView = LogUtil.getInstance()
    discard

proc initOverrideObjectConfigRootContextView*(this: OverrideObjectConfigRootContextView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsOverrideObjectConfigRootContextView()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfOverrideObjectConfigRootContextView.putF(jstr("View Name: ") & jstr(transformInfoInterface.getName()), this, "OverrideObjectRootContextView()")

proc newOverrideObjectConfigRootContextView*(transformInfoInterface: TransformInfoInterface): OverrideObjectConfigRootContextView =
    result = jnewNamed(OverrideObjectConfigRootContextView(), "views.business.context.OverrideObjectConfigRootContextView")
    initOverrideObjectConfigRootContextView(result, transformInfoInterface)

method view*(this: OverrideObjectConfigRootContextView): string {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfOverrideObjectConfigRootContextView.putF(jstr("View Name: ") & jstr(this.getTransformInfoInterface().getName()), this, "view()")
            var rootTransformInfoInterface: TransformInfoInterface = TransformInfoInterface(JObject(newTransformInfoHttp(TransformInfoHttp(JObject(this.getTransformInfoInterface())))))
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.getTransformInfoInterface().getStoreName())
            stringBuffer.append(CommonSeps.getInstance().SPACE)
            var nameStart: string = stringBuffer.toString()
            if this.getTransformInfoInterface().getName().indexOf(GeneratorTransformInfoData.NAME) > 0:
                rootTransformInfoInterface.setName(jstr(nameStart) & jstr(GeneratorTransformInfoData.NAME))
                discard
            elif this.getTransformInfoInterface().getName().indexOf(RootTransformInfoData.NAME) > 0:
                rootTransformInfoInterface.setName(jstr(nameStart) & jstr(RootTransformInfoData.NAME))
                discard
            else:
                raise newJException("Exception", "Override Currently Not Supported")
            var overrideObjectConfigDocument: Document = this.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfOverrideObjectConfigRootContextView.putF(jstr("Retrieved OverrideObjectConfig: ") & jstr(XmlDocumentHelper.toString(overrideObjectConfigDocument)), this, "view()")
            let transformFactory: TransformFactory = TransformFactory.getInstance()
            var rootComponentInterface: TransformInterface = transformFactory.getInstance(this.abeClientInformation, rootTransformInfoInterface.getName(), rootTransformInfoInterface)
            var transformTemplateInterface: TransformTemplateInterface = TransformTemplateInterface(JObject(rootComponentInterface))
            var componentInterface: TransformInterface = transformFactory.getInstance(this.abeClientInformation, transformTemplateInterface.getName(), rootComponentInterface.getTransformInfoInterface())
            var transformInfoObjectConfigInterface: TransformInfoObjectConfigInterface = TransformInfoObjectConfigAndManipulatorFactory.getInstance().getInstance(this.abeClientInformation, componentInterface.getTransformInfoInterface(), overrideObjectConfigDocument)
            componentInterface.getTransformInfoInterface().setObjectConfigInterface(transformInfoObjectConfigInterface)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfOverrideObjectConfigRootContextView.putF(jstr("Set OverrideObjectConfig: ") & jstr(componentInterface.getTransformInfoInterface().getObjectConfigInterface().toString()), this, "view()")
            return componentInterface.view()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfOverrideObjectConfigRootContextView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newOverrideObjectConfigRootContextViewHook1):
    newOverrideObjectConfigRootContextViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newOverrideObjectConfigRootContextView(transformInfoInterface)


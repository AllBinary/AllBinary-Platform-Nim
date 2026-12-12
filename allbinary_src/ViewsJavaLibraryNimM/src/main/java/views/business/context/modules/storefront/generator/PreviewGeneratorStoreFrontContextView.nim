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
# package views.business.context.modules.storefront.generator

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import views/business/context/modules/storefront/generator/GeneratorStoreFrontContextView as GeneratorStoreFrontContextViewModule
export GeneratorStoreFrontContextViewModule

type
    PreviewGeneratorStoreFrontContextView* = ref object of GeneratorStoreFrontContextView
        logUtilOfPreviewGeneratorStoreFrontContextView*: LogUtil

proc newPreviewGeneratorStoreFrontContextView*(transformInfoInterface: TransformInfoInterface): PreviewGeneratorStoreFrontContextView
proc initPreviewGeneratorStoreFrontContextView*(this: PreviewGeneratorStoreFrontContextView, transformInfoInterface: TransformInfoInterface)
method view*(this: PreviewGeneratorStoreFrontContextView): string {.discardable.}

import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfosData as TransformInfosDataModule
export TransformInfosDataModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPreviewGeneratorStoreFrontContextView(this: PreviewGeneratorStoreFrontContextView) =
    this.logUtilOfPreviewGeneratorStoreFrontContextView = LogUtil.getInstance()
    discard

proc initPreviewGeneratorStoreFrontContextView*(this: PreviewGeneratorStoreFrontContextView, transformInfoInterface: TransformInfoInterface) =
        initGeneratorStoreFrontContextView(this, transformInfoInterface)
        this.initFieldsPreviewGeneratorStoreFrontContextView()

proc newPreviewGeneratorStoreFrontContextView*(transformInfoInterface: TransformInfoInterface): PreviewGeneratorStoreFrontContextView =
    result = jnewNamed(PreviewGeneratorStoreFrontContextView(), "views.business.context.modules.storefront.generator.PreviewGeneratorStoreFrontContextView")
    initPreviewGeneratorStoreFrontContextView(result, transformInfoInterface)

method view*(this: PreviewGeneratorStoreFrontContextView): string {.discardable.} =
        try:
            var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(this.getTransformInfoInterface()))
            httpTransformInfoInterface.getPropertiesHashMap().put(TransformInfoData.getInstance().PARTIAL, jstr(CommonSeps.getInstance().SPACE) & jstr(TransformInfosData.getInstance().PREVIEW))
            return this.view(TransformInfosData.getInstance().PREVIEW)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfPreviewGeneratorStoreFrontContextView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newPreviewGeneratorStoreFrontContextViewHook1):
    newPreviewGeneratorStoreFrontContextViewHook1 = proc (transformInfoInterface: TransformInfoInterface): GeneratorStoreFrontContextView = newPreviewGeneratorStoreFrontContextView(transformInfoInterface)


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
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    GeneratorStoreFrontContextView* = ref object of HttpStoreComponentView
        logUtilOfGeneratorStoreFrontContextView*: LogUtil

proc newGeneratorStoreFrontContextView*(transformInfoInterface: TransformInfoInterface): GeneratorStoreFrontContextView
proc initGeneratorStoreFrontContextView*(this: GeneratorStoreFrontContextView, transformInfoInterface: TransformInfoInterface)
method view*(this: GeneratorStoreFrontContextView, group: string): string {.base, discardable.}
method view*(this: GeneratorStoreFrontContextView): string {.discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/visual/transform/generator/TransformsGeneratorUtil as TransformsGeneratorUtilModule
export TransformsGeneratorUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfosData as TransformInfosDataModule
export TransformInfosDataModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsGeneratorStoreFrontContextView(this: GeneratorStoreFrontContextView) =
    this.logUtilOfGeneratorStoreFrontContextView = LogUtil.getInstance()
    discard

proc initGeneratorStoreFrontContextView*(this: GeneratorStoreFrontContextView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsGeneratorStoreFrontContextView()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfGeneratorStoreFrontContextView.putF(jstr("View Name: ") & jstr(transformInfoInterface.getName()), this, this.commonStrings.CONSTRUCTOR)

proc newGeneratorStoreFrontContextView*(transformInfoInterface: TransformInfoInterface): GeneratorStoreFrontContextView =
    result = jnewNamed(GeneratorStoreFrontContextView(), "views.business.context.modules.storefront.generator.GeneratorStoreFrontContextView")
    initGeneratorStoreFrontContextView(result, transformInfoInterface)

method view*(this: GeneratorStoreFrontContextView, group: string): string {.base, discardable.} =
        var jresult: string = TransformsGeneratorUtil.getInstance().generateComponentsFromObjectConfig(this.abeClientInformation, this.getTransformInfoInterface(), group)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPEXTRAOUTPUT):
            return jresult
        else:
            return StringUtil.getInstance().EMPTY_STRING

method view*(this: GeneratorStoreFrontContextView): string {.discardable.} =
        try:
            return this.view(TransformInfosData.getInstance().ALL)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfGeneratorStoreFrontContextView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newGeneratorStoreFrontContextViewHook1):
    newGeneratorStoreFrontContextViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newGeneratorStoreFrontContextView(transformInfoInterface)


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
# package views.admin.customizers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/Arrays as ArraysModule
export ArraysModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    CustomizersView* = ref object of HttpStoreComponentView
        logUtilOfCustomizersView*: LogUtil
        commonStringsOfCustomizersView*: CommonStrings
        customizersVector*: BasicArrayList

converter jAsDomNodeInterface*(value: CustomizersView): DomNodeInterface = cast[DomNodeInterface](value)
proc newCustomizersView*(transformInfoInterface: TransformInfoInterface): CustomizersView
proc initCustomizersView*(this: CustomizersView, transformInfoInterface: TransformInfoInterface)
method toXmlNode*(this: CustomizersView, document: Document): Node {.base, discardable.}
method addDomNodeInterfaces*(this: CustomizersView) {.base.}
method view*(this: CustomizersView): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder as TransformInfoEntityBuilderModule
export TransformInfoEntityBuilderModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/control/sort/StringComparator as StringComparatorModule
export StringComparatorModule
import org/allbinary/logic/visual/transform/info/CustomizerTransformInfoData as CustomizerTransformInfoDataModule
export CustomizerTransformInfoDataModule
import org/allbinary/logic/visual/transform/template/customizer/TransformTemplateCustomizerData as TransformTemplateCustomizerDataModule
export TransformTemplateCustomizerDataModule
import org/allbinary/logic/visual/transform/template/customizer/TransformTemplateCustomizersData as TransformTemplateCustomizersDataModule
export TransformTemplateCustomizersDataModule
import org/allbinary/logic/visual/transform/template/customizer/bodies/BodyData as BodyDataModule
export BodyDataModule
import org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleData as TitleDataModule
export TitleDataModule
import org/allbinary/logic/visual/transform/template/util/TransformTemplateCustomizerUtil as TransformTemplateCustomizerUtilModule
export TransformTemplateCustomizerUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCustomizersView(this: CustomizersView) =
    this.logUtilOfCustomizersView = LogUtil.getInstance()
    this.commonStringsOfCustomizersView = CommonStrings.getInstance()
    
    discard

proc initCustomizersView*(this: CustomizersView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsCustomizersView()
        this.customizersVector = TransformInfoEntityBuilder.getInstance().getNames(this.getWeblisketSession().getStoreName())

proc newCustomizersView*(transformInfoInterface: TransformInfoInterface): CustomizersView =
    result = jnewNamed(CustomizersView(), "views.admin.customizers.CustomizersView")
    initCustomizersView(result, transformInfoInterface)

method toXmlNode*(this: CustomizersView, document: Document): Node {.base, discardable.} =
        try:
            let node: Node = document.createElement(TransformTemplateCustomizersData.NAME)
            let unsortedCustomizerViewVector: BasicArrayList = newBasicArrayListD()
            let size: int32 = this.customizersVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    let viewName: string = jCastString(this.customizersVector.get(index))
                    if jIndexOf(viewName, CustomizerTransformInfoData.NAME) > 0 and jIndexOf(viewName, GLOBALS2.EDIT) > 0 and jIndexOf(viewName, BodyData.getInstance().VIEWNAMEKEY) > 0 and jIndexOf(viewName, TitleData.getInstance().VIEWNAMEKEY) > 0:
                        unsortedCustomizerViewVector.add(viewName)
            let objectArray: JArray[JObject] = cast[JArray[JObject]](unsortedCustomizerViewVector.toArray())
            Arrays.sort(objectArray, newStringComparator())
            block:
                var index: int32 = 0
                while index < objectArray.length:
                    defer: index = index +% 1
                    let viewName: string = jCastString(objectArray[index])
                    let viewNameNode: Node = ModDomHelper.createNameValueNodes(document, TransformTemplateCustomizerData.NAME, viewName, TransformTemplateCustomizerUtil.getInstance().getPageNameHack(viewName, this.getWeblisketSession().getStoreName()))
                    node.appendChild(viewNameNode)
            return node
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR):
                this.logUtilOfCustomizersView.put(this.commonStringsOfCustomizersView.FAILURE, this, "toXmlNode", e)
            return nil

method addDomNodeInterfaces*(this: CustomizersView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))

method view*(this: CustomizersView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfCustomizersView.put(this.commonStringsOfCustomizersView.EXCEPTION, this, "view()", e)
            raise e

when declared(newCustomizersViewHook1):
    newCustomizersViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newCustomizersView(transformInfoInterface)


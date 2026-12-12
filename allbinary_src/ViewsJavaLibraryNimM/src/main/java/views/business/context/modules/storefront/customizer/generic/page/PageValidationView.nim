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
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/ValidationComponentInterface as ValidationComponentInterfaceModule
export ValidationComponentInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/business/context/modules/storefront/customizer/generic/page/PageView as PageViewModule
export PageViewModule

type
    PageValidationView* = ref object of PageView
        logUtilOfPageValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: PageValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: PageValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: PageValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: PageValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: PageValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newPageValidationView*(transformInfoInterface: TransformInfoInterface): PageValidationView
proc initPageValidationView*(this: PageValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: PageValidationView): bool {.base, discardable.}
method validationInfo*(this: PageValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: PageValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: PageValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: PageValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/transform/info/TransformInfoEntity as TransformInfoEntityModule
export TransformInfoEntityModule
import org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder as TransformInfoEntityBuilderModule
export TransformInfoEntityBuilderModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/info/TransformInfo as TransformInfoModule
export TransformInfoModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigInterface as TransformInfoObjectConfigInterfaceModule
export TransformInfoObjectConfigInterfaceModule
import org/allbinary/logic/visual/transform/template/customizer/page/PageValidation as PageValidationModule
export PageValidationModule
import org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleData as TitleDataModule
export TitleDataModule
import views/business/context/modules/storefront/customizer/CustomizerUtil as CustomizerUtilModule
export CustomizerUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPageValidationView(this: PageValidationView) =
    this.logUtilOfPageValidationView = LogUtil.getInstance()
    discard

proc initPageValidationView*(this: PageValidationView, transformInfoInterface: TransformInfoInterface) =
        initPageView(this, transformInfoInterface)
        this.initFieldsPageValidationView()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfPageValidationView.putF(jstr("View Name: ") & jstr(transformInfoInterface.getName()), this, "PageViewValidation()")

proc newPageValidationView*(transformInfoInterface: TransformInfoInterface): PageValidationView =
    result = jnewNamed(PageValidationView(), "views.business.context.modules.storefront.customizer.generic.page.PageValidationView")
    initPageValidationView(result, transformInfoInterface)

method isValid*(this: PageValidationView): bool {.base, discardable.} =
        try:
            var isValid: bool = true
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfPageValidationView.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID)
            var transformInfoEntityInterface: TransformInfoEntity = TransformInfoEntityBuilder.getInstance()
            var pageObjectConfigInterface: TransformInfoObjectConfigInterface = this.getTransformInfoInterface().getObjectConfigInterface()
            var allViewsToBeModifiedVector: BasicArrayList = pageObjectConfigInterface.getGroupTransforms()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfPageValidationView.putF(jstr("Views To Be Modified: ") & jstr(allViewsToBeModifiedVector.size()), this, "get(transformInfoInterface)")
            let size: int32 = allViewsToBeModifiedVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var transformInfoInterface: TransformInfo = TransformInfo(JObject(allViewsToBeModifiedVector.get(index)))
                    var viewNameOfViewToBeModified: string = transformInfoInterface.getName()
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                        var stringBuffer: StringMaker = newStringMaker()
                        stringBuffer.append(this.getTransformInfoInterface().getName())
                        stringBuffer.append(" is modifying view: ")
                        stringBuffer.append(viewNameOfViewToBeModified)
                        this.logUtilOfPageValidationView.putF(stringBuffer.toString(), this, "insert()")
                    var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(this.getTransformInfoInterface()))
                    var specifiedTransformInfoInterface: TransformInfoInterface = transformInfoEntityInterface.get(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext())
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                        var stringBuffer: StringMaker = newStringMaker()
                        stringBuffer.append(this.getTransformInfoInterface().getName())
                        stringBuffer.append(" is adding data to view: ")
                        stringBuffer.append(viewNameOfViewToBeModified)
                        this.logUtilOfPageValidationView.putF(stringBuffer.toString(), this, "insert()")
                    var hashMap: HashMap = StdUtil.getInstance().createHashMap()
                    var title: string = jSubstring(specifiedTransformInfoInterface.getName(), this.getTransformInfoInterface().getStoreName().length())
                    if jCompareTo(title, "index") == 0:
                        hashMap.put(TitleData.getInstance().TEXT, jstr(this.getTransformInfoInterface().getStoreName()) & jstr(" - Home Page"))
                        discard
                    else:
                        hashMap.put(TitleData.getInstance().TEXT, jstr(jstr(this.getTransformInfoInterface().getStoreName()) & jstr(" -")) & jstr(title))
                    var pageValidation: PageValidation = newPageValidation(hashMap)
                    if pageValidation.isValid() == false:
                        isValid = false
                    if isValid == true:
                        var document: Document = DomDocumentHelper.create()
                        document.appendChild(pageValidation.toXmlNode(document))
                        var documentString: string = XmlDocumentHelper.toString(document)
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                            var stringBuffer: StringMaker = newStringMaker()
                            stringBuffer.append(viewNameOfViewToBeModified)
                            stringBuffer.append(" is changing data in ")
                            stringBuffer.append(specifiedTransformInfoInterface.getDataFilePath().toString())
                            stringBuffer.append(" to the following data:\n")
                            stringBuffer.append(documentString)
                            this.logUtilOfPageValidationView.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
                        CustomizerUtil.getInstance().write(specifiedTransformInfoInterface, documentString)
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfPageValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: PageValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            var transformInfoEntityInterface: TransformInfoEntity = TransformInfoEntityBuilder.getInstance()
            var objectConfig: TransformInfoObjectConfigInterface = this.getTransformInfoInterface().getObjectConfigInterface()
            var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(this.getTransformInfoInterface()))
            var allViewsToBeModifiedVector: BasicArrayList = objectConfig.getGroupTransforms()
            let size: int32 = allViewsToBeModifiedVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var transformInfoInterface: TransformInfo = TransformInfo(JObject(allViewsToBeModifiedVector.get(index)))
                    var viewNameOfViewToBeModified: string = transformInfoInterface.getName()
                    var specifiedTransformInfoInterface: TransformInfoInterface = transformInfoEntityInterface.get(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext())
                    var hashMap: HashMap = StdUtil.getInstance().createHashMap()
                    var title: string = jSubstring(specifiedTransformInfoInterface.getName(), this.getTransformInfoInterface().getStoreName().length())
                    if jCompareTo(title, "index") == 0:
                        hashMap.put(TitleData.getInstance().TEXT, jstr(this.getTransformInfoInterface().getStoreName()) & jstr(" - Home Page"))
                        discard
                    else:
                        hashMap.put(TitleData.getInstance().TEXT, jstr(jstr(this.getTransformInfoInterface().getStoreName()) & jstr(" -")) & jstr(title))
                    var pageValidation: PageValidation = newPageValidation(hashMap)
                    if pageValidation.isValid() == false:
                        stringBuffer.append(jstr("TransformInfo Name for PageValidation:") & jstr(specifiedTransformInfoInterface.getName()))
                        stringBuffer.append(jstr("PageValidation:") & jstr(hashMap))
                        stringBuffer.append(jstr("PageValidation Info:") & jstr(pageValidation.validationInfo()))
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfPageValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "An auto generated page name was invalid."

method toValidationInfoDoc*(this: PageValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: PageValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: PageValidationView): TransformInfoInterface {.discardable.} =
        return procCall(PageView(this).getTransformInfoInterface())

when declared(newPageValidationViewHook1):
    newPageValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): PageView = newPageValidationView(transformInfoInterface)


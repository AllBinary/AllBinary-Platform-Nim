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
import java/lang/Boolean as BooleanModule
export BooleanModule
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
import views/business/context/modules/storefront/customizer/includes/style/theme/ThemeCustomizerView as ThemeCustomizerViewModule
export ThemeCustomizerViewModule

type
    EditThemeValidationView* = ref object of ThemeCustomizerView
        logUtilOfEditThemeValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: EditThemeValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: EditThemeValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: EditThemeValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: EditThemeValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: EditThemeValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newEditThemeValidationView*(transformInfoInterface: TransformInfoInterface): EditThemeValidationView
proc initEditThemeValidationView*(this: EditThemeValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: EditThemeValidationView): bool {.base, discardable.}
method validationInfo*(this: EditThemeValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: EditThemeValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: EditThemeValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: EditThemeValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/business/category/CategoryFactoryInterface as CategoryFactoryInterfaceModule
export CategoryFactoryInterfaceModule
import org/allbinary/business/category/CategoryInterface as CategoryInterfaceModule
export CategoryInterfaceModule
import org/allbinary/business/category/store/theme/StoreThemeCategoryFactory as StoreThemeCategoryFactoryModule
export StoreThemeCategoryFactoryModule
import org/allbinary/business/category/store/theme/StoreThemeCategoryInterface as StoreThemeCategoryInterfaceModule
export StoreThemeCategoryInterfaceModule
import org/allbinary/business/category/store/theme/StoreThemeCategoryPathValidationView as StoreThemeCategoryPathValidationViewModule
export StoreThemeCategoryPathValidationViewModule
import org/allbinary/data/tree/category/CategoryLoaderFactory as CategoryLoaderFactoryModule
export CategoryLoaderFactoryModule
import org/allbinary/data/tree/category/CategoryLoaderInterface as CategoryLoaderInterfaceModule
export CategoryLoaderInterfaceModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsEditThemeValidationView(this: EditThemeValidationView) =
    this.logUtilOfEditThemeValidationView = LogUtil.getInstance()
    discard

proc initEditThemeValidationView*(this: EditThemeValidationView, transformInfoInterface: TransformInfoInterface) =
        initThemeCustomizerView(this, transformInfoInterface)
        this.initFieldsEditThemeValidationView()

proc newEditThemeValidationView*(transformInfoInterface: TransformInfoInterface): EditThemeValidationView =
    result = jnewNamed(EditThemeValidationView(), "views.business.context.modules.storefront.customizer.includes.style.theme.EditThemeValidationView")
    initEditThemeValidationView(result, transformInfoInterface)

method isValid*(this: EditThemeValidationView): bool {.base, discardable.} =
        try:
            var isValid: bool = true
            var categoryFactoryInterface: CategoryFactoryInterface = newStoreThemeCategoryFactory(this.getTransformInfoInterface())
            var categoryLoaderInterface: CategoryLoaderInterface = CategoryLoaderFactory.getInstance(categoryFactoryInterface)
            var rootStoreThemeCategoryInterface: StoreThemeCategoryInterface = StoreThemeCategoryInterface(JObject(categoryFactoryInterface.getRootInstance()))
            var storeThemeCategoryInterface: StoreThemeCategoryInterface = StoreThemeCategoryInterface(JObject(categoryLoaderInterface.getAll(CategoryInterface(JObject(rootStoreThemeCategoryInterface)))))
            this.validationInterface = newStoreThemeCategoryPathValidationView(StoreThemeCategoryInterface(JObject(storeThemeCategoryInterface)))
            isValid = this.validationInterface.isValid()
            var domNodeInterface: DomNodeInterface = DomNodeInterface(JObject(this.validationInterface))
            var document: Document = DomDocumentHelper.create()
            document.appendChild(domNodeInterface.toXmlNode(document))
            var documentString: string = XmlDocumentHelper.toString(document)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfEditThemeValidationView.putF(jstr("Setting Data: ") & jstr(documentString), this, this.commonStrings.CONSTRUCTOR)
            this.getTransformInfoInterface().setData(documentString)
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfEditThemeValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: EditThemeValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.validationInterface.validationInfo())
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfEditThemeValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: EditThemeValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: EditThemeValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: EditThemeValidationView): TransformInfoInterface {.discardable.} =
        return procCall(ThemeCustomizerView(this).getTransformInfoInterface())

when declared(newEditThemeValidationViewHook1):
    newEditThemeValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): ThemeCustomizerView = newEditThemeValidationView(transformInfoInterface)


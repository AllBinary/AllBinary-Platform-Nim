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
# package org.allbinary.logic.visual.theme

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/category/store/theme/StoreThemeCategoryInterface as StoreThemeCategoryInterfaceModule
export StoreThemeCategoryInterfaceModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/visual/transform/info/CompositeTransformInfoInterface as CompositeTransformInfoInterfaceModule
export CompositeTransformInfoInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/logic/visual/transform/template/customizer/includes/style/css/template/retail/CssStyleValidation as CssStyleValidationModule
export CssStyleValidationModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/visual/theme/ThemeInterface as ThemeInterfaceModule
export ThemeInterfaceModule

type
    ThemeValidation* = ref object of ThemeInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        transformInfoInterface*: TransformInfoInterface
        styleValidationInterface*: ValidationInterface
        themeName*: string
        themePreviewImageName*: string
        webAppAbPath*: AbPath
        categoryAbPath*: AbPath
        fileAbPath*: AbPath

converter jAsValidationInterface*(value: ThemeValidation): ValidationInterface = cast[ValidationInterface](value)
converter jAsDomNodeInterface*(value: ThemeValidation): DomNodeInterface = cast[DomNodeInterface](value)
converter jAsCompositeTransformInfoInterface*(value: ThemeValidation): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
proc newThemeValidation*(transformInfoInterface: TransformInfoInterface, cssStyleValidation: CssStyleValidation, categoryThemePath: string): ThemeValidation
proc newThemeValidation*(transformInfoInterface: TransformInfoInterface, hashMap: HashMap): ThemeValidation
proc newThemeValidation*(storeThemeCategoryInterface: StoreThemeCategoryInterface, node: Node): ThemeValidation
proc initThemeValidation*(this: ThemeValidation, transformInfoInterface: TransformInfoInterface, cssStyleValidation: CssStyleValidation, categoryThemePath: string)
proc initThemeValidation*(this: ThemeValidation, transformInfoInterface: TransformInfoInterface, hashMap: HashMap)
proc initThemeValidation*(this: ThemeValidation, storeThemeCategoryInterface: StoreThemeCategoryInterface, node: Node)
method init*(this: ThemeValidation) {.base.}
method init*(this: ThemeValidation, storeThemeCategoryInterface: StoreThemeCategoryInterface) {.base.}
method getTransformInfoInterface*(this: ThemeValidation): TransformInfoInterface {.base, discardable.}
method getName*(this: ThemeValidation): string {.discardable.}
method getPreviewImageName*(this: ThemeValidation): string {.discardable.}
method getPreviewImagePath*(this: ThemeValidation): string {.discardable.}
method getPath*(this: ThemeValidation): string {.discardable.}
method getCssStyleValidation*(this: ThemeValidation): CssStyleValidation {.base, discardable.}
method isValid*(this: ThemeValidation): bool {.base, discardable.}
method validationInfo*(this: ThemeValidation): string {.base, discardable.}
method toValidationInfoDoc*(this: ThemeValidation): Document {.base, discardable.}
method toValidationInfoNode*(this: ThemeValidation, document: Document): Node {.base, discardable.}
method getKey*(this: ThemeValidation): JObject {.discardable.}
method toVector*(this: ThemeValidation): BasicArrayList {.discardable.}
method toHashMap*(this: ThemeValidation): HashMap {.discardable.}
method toXmlNode*(this: ThemeValidation, document: Document): Node {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/category/CategoryData as CategoryDataModule
export CategoryDataModule
import org/allbinary/business/category/CategoryFactoryInterface as CategoryFactoryInterfaceModule
export CategoryFactoryInterfaceModule
import org/allbinary/business/category/store/theme/StoreThemeCategoryFactory as StoreThemeCategoryFactoryModule
export StoreThemeCategoryFactoryModule
import org/allbinary/data/tree/category/CategoryLoaderFactory as CategoryLoaderFactoryModule
export CategoryLoaderFactoryModule
import org/allbinary/data/tree/category/CategoryLoaderInterface as CategoryLoaderInterfaceModule
export CategoryLoaderInterfaceModule
import org/allbinary/data/tree/dom/DomData as DomDataModule
export DomDataModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/sql/AbSqlData as AbSqlDataModule
export AbSqlDataModule
import org/allbinary/logic/control/crypt/file/CryptFileReader as CryptFileReaderModule
export CryptFileReaderModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/io/path/PathUtil as PathUtilModule
export PathUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/theme/ThemeData as ThemeDataModule
export ThemeDataModule


# Java field initializers run after the base initializer
proc initFieldsThemeValidation(this: ThemeValidation) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    
    
    
    
    discard

proc initThemeValidation*(this: ThemeValidation, transformInfoInterface: TransformInfoInterface, cssStyleValidation: CssStyleValidation, categoryThemePath: string) =
        this.initFieldsThemeValidation()
        this.transformInfoInterface = transformInfoInterface
        let pathData: AbPathData = AbPathData.getInstance()
        let pathUtil: PathUtil = PathUtil.getInstance()
        this.categoryAbPath = pathUtil.removeNameFromPath(categoryThemePath)
        this.themeName = pathData.getNameFromPath(categoryThemePath)
        this.styleValidationInterface = cssStyleValidation
        this.init()

proc newThemeValidation*(transformInfoInterface: TransformInfoInterface, cssStyleValidation: CssStyleValidation, categoryThemePath: string): ThemeValidation =
    result = jnewNamed(ThemeValidation(), "org.allbinary.logic.visual.theme.ThemeValidation")
    initThemeValidation(result, transformInfoInterface, cssStyleValidation, categoryThemePath)

proc initThemeValidation*(this: ThemeValidation, transformInfoInterface: TransformInfoInterface, hashMap: HashMap) =
        this.initFieldsThemeValidation()
        this.transformInfoInterface = transformInfoInterface
        var categoryThemeAbPath: AbPath = newAbPath(jCastString(hashMap.get(ThemeData.getInstance().PATH)), StringUtil.getInstance().EMPTY_STRING)
        let pathData: AbPathData = AbPathData.getInstance()
        let pathUtil: PathUtil = PathUtil.getInstance()
        this.categoryAbPath = pathUtil.removeNameFromPath(categoryThemeAbPath.toString())
        this.themeName = pathData.getNameFromPath(categoryThemeAbPath.toString())
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("CategoryThemePath: ")
            stringBuffer.append(categoryThemeAbPath.toString())
            stringBuffer.append(" & CategoryPath: ")
            stringBuffer.append(this.categoryAbPath.toString())
            stringBuffer.append(" & ThemeName: ")
            stringBuffer.append(this.themeName)
            this.logUtil.putF("Http Request Constructor", this, stringBuffer.toString())
        this.init()

proc newThemeValidation*(transformInfoInterface: TransformInfoInterface, hashMap: HashMap): ThemeValidation =
    result = jnewNamed(ThemeValidation(), "org.allbinary.logic.visual.theme.ThemeValidation")
    initThemeValidation(result, transformInfoInterface, hashMap)

proc initThemeValidation*(this: ThemeValidation, storeThemeCategoryInterface: StoreThemeCategoryInterface, node: Node) =
        this.initFieldsThemeValidation()
        this.transformInfoInterface = storeThemeCategoryInterface.getTransformInfoInterface()
        this.categoryAbPath = storeThemeCategoryInterface.getPath()
        var themeNameNode: Node = DomSearchHelper.getNode(ThemeData.getInstance().NAME, node.getChildNodes())
        var valueNode: Node = DomSearchHelper.getNode(DomData.VALUE, themeNameNode.getChildNodes())
        this.themeName = DomNodeHelper.getTextNodeValue(valueNode)
        var previewImageNameNode: Node = DomSearchHelper.getNode(ThemeData.getInstance().PREVIEW_IMAGE_NAME, node.getChildNodes())
        var previewImageNameValueNode: Node = DomSearchHelper.getNode(DomData.VALUE, previewImageNameNode.getChildNodes())
        this.themePreviewImageName = DomNodeHelper.getTextNodeValue(previewImageNameValueNode)
        this.webAppAbPath = storeThemeCategoryInterface.getWebAppPath()
        this.init(storeThemeCategoryInterface)

proc newThemeValidation*(storeThemeCategoryInterface: StoreThemeCategoryInterface, node: Node): ThemeValidation =
    result = jnewNamed(ThemeValidation(), "org.allbinary.logic.visual.theme.ThemeValidation")
    initThemeValidation(result, storeThemeCategoryInterface, node)

method init*(this: ThemeValidation) {.base.} =
        var categoryFactoryInterface: CategoryFactoryInterface = newStoreThemeCategoryFactory(this.getTransformInfoInterface())
        var categoryLoaderInterface: CategoryLoaderInterface = CategoryLoaderFactory.getInstance(categoryFactoryInterface)
        var rootStoreThemeCategoryInterface: StoreThemeCategoryInterface = StoreThemeCategoryInterface(JObject(categoryFactoryInterface.getRootInstance()))
        this.init(rootStoreThemeCategoryInterface)

method init*(this: ThemeValidation, storeThemeCategoryInterface: StoreThemeCategoryInterface) {.base.} =
        this.fileAbPath = newAbPath(jstr(storeThemeCategoryInterface.getRootFilePath().toString()) & jstr(this.categoryAbPath.toString()), StringUtil.getInstance().EMPTY_STRING)
        this.webAppAbPath = storeThemeCategoryInterface.getWebAppPath()

method getTransformInfoInterface*(this: ThemeValidation): TransformInfoInterface {.base, discardable.} =
        return this.transformInfoInterface

method getName*(this: ThemeValidation): string {.discardable.} =
        return this.themeName

method getPreviewImageName*(this: ThemeValidation): string {.discardable.} =
        return this.themePreviewImageName

method getPreviewImagePath*(this: ThemeValidation): string {.discardable.} =
        return jstr(this.webAppAbPath.toString()) & jstr(this.categoryAbPath.toString())

method getPath*(this: ThemeValidation): string {.discardable.} =
        return this.categoryAbPath.toString()

method getCssStyleValidation*(this: ThemeValidation): CssStyleValidation {.base, discardable.} =
        if (jIsNil(this.styleValidationInterface)):
            var cssStyleFileAbPath: AbPath = newAbPath(this.fileAbPath.toString(), jstr(jstr(this.themeName) & jstr(AbPathData.getInstance().EXTENSION_SEP)) & jstr(CategoryData.getInstance().UNCRYPTED_EXTENSION))
            var cryptFileReader: CryptFileReader = newCryptFileReader(CategoryData.getInstance().UNCRYPTED_EXTENSION, CategoryData.getInstance().ENCRYPTED_EXTENSION)
            var document: Document = DomDocumentHelper.create(cryptFileReader.get(cssStyleFileAbPath))
            this.styleValidationInterface = newCssStyleValidation(document)
        return CssStyleValidation(JObject(this.styleValidationInterface))

method isValid*(this: ThemeValidation): bool {.base, discardable.} =
        try:
            var isValid: bool = true
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID)
            if (not StringValidationUtil.getInstance().isValidRequired(this.categoryAbPath.toString(), AbSqlData.MINSTRING, AbSqlData.MAXSTRING)):
                isValid = false
            if (not StringValidationUtil.getInstance().isValidRequired(this.themeName, AbSqlData.MINSTRING, AbSqlData.MAXSTRING)):
                isValid = false
            if (not this.getCssStyleValidation().isValid().booleanValue()):
                isValid = false
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("End: ") & jstr(isValid), this, this.commonStrings.IS_VALID)
            return isValid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: ThemeValidation): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Theme Validation Error")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: ThemeValidation): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: ThemeValidation, document: Document): Node {.base, discardable.} =
        return nil

method getKey*(this: ThemeValidation): JObject {.discardable.} =
        return JObject(JObject(this.getName()))

method toVector*(this: ThemeValidation): BasicArrayList {.discardable.} =
        var vector: BasicArrayList = newBasicArrayListD()
        vector.add(this.getName())
        vector.add(this.getPath())
        vector.add(this.getPreviewImageName())
        vector.add(this.getPreviewImagePath())
        return vector

method toHashMap*(this: ThemeValidation): HashMap {.discardable.} =
        var themeData: ThemeData = ThemeData.getInstance()
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(themeData.NAME, this.getName())
        hashMap.put(themeData.PATH, this.getPath())
        hashMap.put(themeData.PREVIEW_IMAGE_NAME, this.getPreviewImageName())
        hashMap.put(themeData.PREVIEW_IMAGE_PATH, this.getPreviewImagePath())
        return hashMap

method toXmlNode*(this: ThemeValidation, document: Document): Node {.base, discardable.} =
        var node: Node = ModDomHelper.createNameValueNodes(document, ThemeData.getInstance().NAME, this.toHashMap())
        var domNodeInterface: DomNodeInterface = DomNodeInterface(JObject(this.getCssStyleValidation()))
        node.appendChild(domNodeInterface.toXmlNode(document))
        return node


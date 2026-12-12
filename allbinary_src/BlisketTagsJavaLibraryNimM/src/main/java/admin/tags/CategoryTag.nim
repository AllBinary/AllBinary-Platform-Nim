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
# package admin.tags

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/reflect/Method as MethodModule
export MethodModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/tags/TableTag as TableTagModule
export TableTagModule

type
    CategoryTag* = ref object of TableTag
        logUtilOfCategoryTag*: LogUtil
        xsl*: string

proc newCategoryTag*(): CategoryTag
proc initCategoryTag*(this: CategoryTag)
method setXsl*(this: CategoryTag, value: string)
method viewCategory*(this: CategoryTag): string {.discardable.}
method viewCategories*(this: CategoryTag): string {.discardable.}
method doStartTag*(this: CategoryTag): int32 {.discardable.}

import admin/taghelpers/CategoryHelperFactory as CategoryHelperFactoryModule
export CategoryHelperFactoryModule
import admin/taghelpers/CategoryRequestHelperFactory as CategoryRequestHelperFactoryModule
export CategoryRequestHelperFactoryModule
import org/allbinary/business/category/CategoryData as CategoryDataModule
export CategoryDataModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCategoryTag(this: CategoryTag) =
    this.logUtilOfCategoryTag = LogUtil.getInstance()
    this.xsl = ""
    discard

proc initCategoryTag*(this: CategoryTag) =
        initTableTag(this)
        this.initFieldsCategoryTag()
        this.setTagHelperFactory(newCategoryHelperFactory())
        this.setTagRequestHelperFactory(newCategoryRequestHelperFactory())

proc newCategoryTag*(): CategoryTag =
    result = jnewNamed(CategoryTag(), "admin.tags.CategoryTag")
    initCategoryTag(result)

method setXsl*(this: CategoryTag, value: string) =
        this.xsl = value

method viewCategory*(this: CategoryTag): string {.discardable.} =
        try:
            var anyType: JObject = newCategoryRequestHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var helperClass: string = jClassName(anyType)
            var `method`: Method = helperClass.getMethod("viewCategory", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to view a Category"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfCategoryTag.put(this.commonStrings.EXCEPTION, this, "viewCategory()", e)
                return error

method viewCategories*(this: CategoryTag): string {.discardable.} =
        try:
            var anyType: JObject = newCategoryRequestHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var helperClass: string = jClassName(anyType)
            var `method`: Method = helperClass.getMethod("viewCategories", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to view a Categories"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfCategoryTag.put(this.commonStrings.EXCEPTION, this, "viewCategories()", e)
                return error

method doStartTag*(this: CategoryTag): int32 {.discardable.} =
        try:
            if this.isEnabled():
                if (not jIsNil(this.getCommand())):
                    this.getPropertiesHashMap().put(TransformInfoData.getInstance().TEMPLATEFILENAME, this.xsl)
                    if this.getCommand().compareTo(CategoryData.getInstance().VIEW) == 0:
                        var output: string = this.viewCategory()
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT):
                            this.pageContext.getOut().print(output)
                    elif this.getCommand().compareTo(CategoryData.getInstance().VIEW) == 0:
                        var output: string = this.viewCategories()
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT):
                            this.pageContext.getOut().print(output)
                    else:
                        return procCall(TableTag(this).doStartTag())
            return TableTag.SKIP_BODY
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e)
                return TableTag.SKIP_BODY
            else:
                let e = jexception
                AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
                return TableTag.SKIP_BODY

when declared(newCategoryTagHook0):
    newCategoryTagHook0 = proc (): TableTag = newCategoryTag()


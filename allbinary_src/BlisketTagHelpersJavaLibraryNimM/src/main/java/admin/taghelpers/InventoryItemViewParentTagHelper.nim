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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/http/request/RequestMapInterface as RequestMapInterfaceModule
export RequestMapInterfaceModule
import tags/HelperTag as HelperTagModule
export HelperTagModule
import views/admin/inventory/InventoryItemView as InventoryItemViewModule
export InventoryItemViewModule
import views/admin/inventory/download/DownloadableInventoryItemView as DownloadableInventoryItemViewModule
export DownloadableInventoryItemViewModule

type
    InventoryItemViewParentTagHelper* = ref object of JObject

proc newInventoryItemViewParentTagHelper*(): InventoryItemViewParentTagHelper
proc getInstance*(t: typedesc[InventoryItemViewParentTagHelper]): InventoryItemViewParentTagHelper {.discardable.}
method getInventoryItemView*(this: InventoryItemViewParentTagHelper, inventoryTag: HelperTag): InventoryItemView {.base, discardable.}
method getDownloadableInventoryItemView*(this: InventoryItemViewParentTagHelper, inventoryTag: HelperTag): DownloadableInventoryItemView {.base, discardable.}
method getRequestMapInterface*(this: InventoryItemViewParentTagHelper, inventoryTag: HelperTag): RequestMapInterface {.base, discardable.}
method checkForValidationViewHelper*(this: InventoryItemViewParentTagHelper, helperObject: JObject) {.base.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/TransformInterface as TransformInterfaceModule
export TransformInterfaceModule
import taghelpers/ValidationViewHelper as ValidationViewHelperModule
export ValidationViewHelperModule

var InventoryItemViewParentTagHelper_instanceValue: InventoryItemViewParentTagHelper
var InventoryItemViewParentTagHelper_instanceSet = false
var InventoryItemViewParentTagHelper_instanceFailed = false
proc instance*(t: typedesc[InventoryItemViewParentTagHelper]): InventoryItemViewParentTagHelper =
    if not InventoryItemViewParentTagHelper_instanceSet:
        InventoryItemViewParentTagHelper_instanceSet = true
        try:
            InventoryItemViewParentTagHelper_instanceValue = newInventoryItemViewParentTagHelper()
        except JException:
            InventoryItemViewParentTagHelper_instanceFailed = true
            raise
    elif InventoryItemViewParentTagHelper_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InventoryItemViewParentTagHelper")
    InventoryItemViewParentTagHelper_instanceValue


proc initInventoryItemViewParentTagHelper*(this: InventoryItemViewParentTagHelper) =
    discard

proc newInventoryItemViewParentTagHelper*(): InventoryItemViewParentTagHelper =
    result = jnewNamed(InventoryItemViewParentTagHelper(), "admin.taghelpers.InventoryItemViewParentTagHelper")
    initInventoryItemViewParentTagHelper(result)

proc getInstance*(t: typedesc[InventoryItemViewParentTagHelper]): InventoryItemViewParentTagHelper {.discardable.} =
        return InventoryItemViewParentTagHelper.instance

method getInventoryItemView*(this: InventoryItemViewParentTagHelper, inventoryTag: HelperTag): InventoryItemView {.base, discardable.} =
        if (not jIsNil(inventoryTag)):
            this.checkForValidationViewHelper(inventoryTag.getHelper())
            var validationViewHelper: ValidationViewHelper = ValidationViewHelper(JObject(inventoryTag.getHelper()))
            var viewObject: TransformInterface = validationViewHelper.getViewObject()
            if viewObject.getTypeId() != InventoryItemView.TYPE_ID:
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Must have ")
                stringBuffer.append("InventoryItemView and not: ")
                stringBuffer.append(jClassName(inventoryTag.getHelper()))
                raise newJException("Exception", stringBuffer.toString())
            return InventoryItemView(JObject(viewObject))
        else:
            raise newJException("Exception", "Must have parent tag.")

method getDownloadableInventoryItemView*(this: InventoryItemViewParentTagHelper, inventoryTag: HelperTag): DownloadableInventoryItemView {.base, discardable.} =
        if (not jIsNil(inventoryTag)):
            this.checkForValidationViewHelper(inventoryTag.getHelper())
            var validationViewHelper: ValidationViewHelper = ValidationViewHelper(JObject(inventoryTag.getHelper()))
            var viewObject: TransformInterface = validationViewHelper.getViewObject()
            if viewObject.getTypeId() != DownloadableInventoryItemView.TYPE_ID:
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Must have ")
                stringBuffer.append("DownloadableInventoryItemView and not: ")
                stringBuffer.append(jClassName(inventoryTag.getHelper()))
                raise newJException("Exception", stringBuffer.toString())
            return DownloadableInventoryItemView(JObject(viewObject))
        else:
            raise newJException("Exception", "Must have parent tag.")

method getRequestMapInterface*(this: InventoryItemViewParentTagHelper, inventoryTag: HelperTag): RequestMapInterface {.base, discardable.} =
        if (not jIsNil(inventoryTag)):
            this.checkForValidationViewHelper(inventoryTag.getHelper())
            var validationViewHelper: ValidationViewHelper = ValidationViewHelper(JObject(inventoryTag.getHelper()))
            var viewObject: TransformInterface = validationViewHelper.getViewObject()
            if viewObject.getTypeId() != InventoryItemView.TYPE_ID and viewObject.getTypeId() != DownloadableInventoryItemView.TYPE_ID:
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Must have ")
                stringBuffer.append("specific TYPE_ID and not: ")
                stringBuffer.append(jClassName(inventoryTag.getHelper()))
                raise newJException("Exception", stringBuffer.toString())
            return RequestMapInterface(JObject(viewObject))
        else:
            raise newJException("Exception", "Must have parent tag.")

method checkForValidationViewHelper*(this: InventoryItemViewParentTagHelper, helperObject: JObject) {.base.} =
        if (not ((helperObject of ValidationViewHelper))):
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Must have ")
            stringBuffer.append("ValidationViewHelper")
            stringBuffer.append("and not: ")
            stringBuffer.append(jClassName(helperObject))
            raise newJException("Exception", stringBuffer.toString())

when defined(jStaticCheck):
    proc jStaticCheckInventoryItemViewParentTagHelper() {.used.} =
        discard InventoryItemViewParentTagHelper.getInstance()
        discard InventoryItemViewParentTagHelper.instance


when defined(jClinits):
    proc jclinitInventoryItemViewParentTagHelper*() =
        discard InventoryItemViewParentTagHelper.instance



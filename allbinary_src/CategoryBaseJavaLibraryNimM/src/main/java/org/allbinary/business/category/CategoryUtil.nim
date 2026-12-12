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
# package org.allbinary.business.category

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    CategoryUtil* = ref object of JObject

proc newCategoryUtil*(): CategoryUtil
proc initCategoryUtil*(this: CategoryUtil)
proc getPathLevel*(t: typedesc[CategoryUtil], categoryPath: AbPath): int32 {.discardable.}
proc getNameFromNode*(t: typedesc[CategoryUtil], node: Node): string {.discardable.}

import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/apache/commons/lang3/StringUtils as StringUtilsModule
export StringUtilsModule
import org/w3c/dom/Attr as AttrModule
export AttrModule
import org/w3c/dom/NamedNodeMap as NamedNodeMapModule
export NamedNodeMapModule
import org/allbinary/business/category/CategoryData as CategoryDataModule
export CategoryDataModule


proc initCategoryUtil*(this: CategoryUtil) =
        discard
        discard

proc newCategoryUtil*(): CategoryUtil =
    result = jnewNamed(CategoryUtil(), "org.allbinary.business.category.CategoryUtil")
    initCategoryUtil(result)

proc getPathLevel*(t: typedesc[CategoryUtil], categoryPath: AbPath): int32 {.discardable.} =
        var count: int32 = StringUtils.countMatches(categoryPath.toString(), AbPathData.getInstance().SEPARATOR)
        return count

proc getNameFromNode*(t: typedesc[CategoryUtil], node: Node): string {.discardable.} =
        var attributes: NamedNodeMap = node.getAttributes()
        var attrNode: Attr = Attr(JObject(attributes.getNamedItem(CategoryData.getInstance().LABEL)))
        if (not jIsNil(attrNode)):
            return attrNode.getValue()
        else:
            var labelNode: Node = DomSearchHelper.getNodeNoThrow(CategoryData.getInstance().LABEL, node.getChildNodes())
            if (not jIsNil(labelNode)):
                return DomNodeHelper.getTextNodeValue(labelNode)
        return StringUtil.getInstance().EMPTY_STRING

when defined(jStaticCheck):
    proc jStaticCheckCategoryUtil() {.used.} =
        discard CategoryUtil.getPathLevel(default(AbPath))
        discard CategoryUtil.getNameFromNode(default(Node))



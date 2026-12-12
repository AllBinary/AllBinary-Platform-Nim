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
# package org.allbinary.logic.control.search

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    SearchParams* = ref object of JObject
        columnsAndSearchValues*: HashMap
        order*: string
        sortBy*: string
        listLength*: string
        startPage*: string
        endPage*: string

proc newSearchParams*(request: HttpServletRequest): SearchParams
proc initSearchParams*(this: SearchParams, request: HttpServletRequest)
method add*(this: SearchParams, column: string, value: string) {.base.}
method setOrder*(this: SearchParams, value: string) {.base.}
method setSortBy*(this: SearchParams, value: string) {.base.}
method setLength*(this: SearchParams, value: string) {.base.}
method setStartPage*(this: SearchParams, value: string) {.base.}
method setEndPage*(this: SearchParams, value: string) {.base.}
method get*(this: SearchParams): HashMap {.base, discardable.}
method getOrder*(this: SearchParams): string {.base, discardable.}
method getSortBy*(this: SearchParams): string {.base, discardable.}
method getLength*(this: SearchParams): string {.base, discardable.}
method getLengthInt*(this: SearchParams): int32 {.base, discardable.}
method getStartPage*(this: SearchParams): string {.base, discardable.}
method getEndPage*(this: SearchParams): string {.base, discardable.}
method getStartPageInt*(this: SearchParams): int32 {.base, discardable.}
method getEndPageInt*(this: SearchParams): int32 {.base, discardable.}
method getParamsNode*(this: SearchParams, document: Document): Node {.base, discardable.}
method getFieldsNode*(this: SearchParams, document: Document): Node {.base, discardable.}
method getOrderNode*(this: SearchParams, document: Document): Node {.base, discardable.}
method getSortByNode*(this: SearchParams, document: Document): Node {.base, discardable.}
method getLengthNode*(this: SearchParams, document: Document): Node {.base, discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/data/tree/dom/ToDomHelper as ToDomHelperModule
export ToDomHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/control/search/SearchData as SearchDataModule
export SearchDataModule


# Java field initializers run after the base initializer
proc initFieldsSearchParams(this: SearchParams) =
    
    this.order = ""
    this.sortBy = ""
    this.listLength = ""
    this.startPage = ""
    this.endPage = ""
    discard

proc initSearchParams*(this: SearchParams, request: HttpServletRequest) =
        this.initFieldsSearchParams()
        this.columnsAndSearchValues = StdUtil.getInstance().createHashMap()
        this.setLength(request.getParameter(SearchData.LENGTH))
        this.setOrder(request.getParameter(SearchData.ORDER))
        var page: string = request.getParameter(SearchData.PAGE)
        this.setStartPage(page)
        this.setEndPage(page)
        this.setSortBy(request.getParameter(SearchData.SORTBY))
        var index: int32 = 0
        var columnName: string = request.getParameter(jstr(SearchData.COLUMNNAME) & jstr("[0]"))
        var columnValue: string = request.getParameter(jstr(SearchData.COLUMNVALUE) & jstr("[0]"))
        while (not jIsNil(columnName)):
            this.add(columnName, columnValue)
            index = index +% 1
            columnName = request.getParameter(jstr(jstr(jstr(SearchData.COLUMNNAME) & jstr("[")) & jstr(index)) & jstr("]"))
            columnValue = request.getParameter(jstr(jstr(jstr(SearchData.COLUMNVALUE) & jstr("[")) & jstr(index)) & jstr("]"))

proc newSearchParams*(request: HttpServletRequest): SearchParams =
    result = jnewNamed(SearchParams(), "org.allbinary.logic.control.search.SearchParams")
    initSearchParams(result, request)

method add*(this: SearchParams, column: string, value: string) {.base.} =
        this.columnsAndSearchValues.put(column, value)

method setOrder*(this: SearchParams, value: string) {.base.} =
        this.order = value

method setSortBy*(this: SearchParams, value: string) {.base.} =
        this.sortBy = value

method setLength*(this: SearchParams, value: string) {.base.} =
        this.listLength = value

method setStartPage*(this: SearchParams, value: string) {.base.} =
        this.startPage = value

method setEndPage*(this: SearchParams, value: string) {.base.} =
        this.endPage = value

method get*(this: SearchParams): HashMap {.base, discardable.} =
        return this.columnsAndSearchValues

method getOrder*(this: SearchParams): string {.base, discardable.} =
        return this.order

method getSortBy*(this: SearchParams): string {.base, discardable.} =
        return this.sortBy

method getLength*(this: SearchParams): string {.base, discardable.} =
        return this.listLength

method getLengthInt*(this: SearchParams): int32 {.base, discardable.} =
        if (not jIsNil(this.listLength)):
            return this.listLength
        else:
            return 0

method getStartPage*(this: SearchParams): string {.base, discardable.} =
        return this.startPage

method getEndPage*(this: SearchParams): string {.base, discardable.} =
        return this.endPage

method getStartPageInt*(this: SearchParams): int32 {.base, discardable.} =
        if (not jIsNil(this.startPage)):
            return this.startPage
        else:
            return 0

method getEndPageInt*(this: SearchParams): int32 {.base, discardable.} =
        if (not jIsNil(this.endPage)):
            return this.endPage
        else:
            return 0

method getParamsNode*(this: SearchParams, document: Document): Node {.base, discardable.} =
        var paramsNode: Node = ModDomHelper.createNameValueNodes(document, SearchData.PARAMS, SearchData.PARAMS)
        paramsNode.appendChild(this.getFieldsNode(document))
        paramsNode.appendChild(this.getOrderNode(document))
        paramsNode.appendChild(this.getSortByNode(document))
        paramsNode.appendChild(this.getLengthNode(document))
        return paramsNode

method getFieldsNode*(this: SearchParams, document: Document): Node {.base, discardable.} =
        var fieldsNode: Node = ModDomHelper.createNameValueNodes(document, SearchData.FIELDS, this.columnsAndSearchValues.size().toString())
        var set: Set = this.columnsAndSearchValues.keySet()
        let searchValueArray: JArray[JObject] = set.toArray()
        let size: int32 = searchValueArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var key: string = jCastString(searchValueArray[index])
                var searchValue: string = jCastString(this.columnsAndSearchValues.get(key))
                fieldsNode.appendChild(ModDomHelper.createNameValueNodes(document, SearchData.FIELD, key, ToDomHelper.convertNull(searchValue)))
        return fieldsNode

method getOrderNode*(this: SearchParams, document: Document): Node {.base, discardable.} =
        return ModDomHelper.createNameValueNodes(document, SearchData.ORDER, ToDomHelper.convertNull(this.getOrder()))

method getSortByNode*(this: SearchParams, document: Document): Node {.base, discardable.} =
        return ModDomHelper.createNameValueNodes(document, SearchData.SORTBY, ToDomHelper.convertNull(this.getSortBy()))

method getLengthNode*(this: SearchParams, document: Document): Node {.base, discardable.} =
        return ModDomHelper.createNameValueNodes(document, SearchData.LENGTH, ToDomHelper.convertNull(this.getLength()))


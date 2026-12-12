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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/context/AbContext as AbContextModule
export AbContextModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/control/search/SearchParams as SearchParamsModule
export SearchParamsModule

type
    SearchRequest* = ref object of AbContext
        xslFile*: string
        pageName*: string
        contentType*: string
        searchParams*: SearchParams
        storeFront*: StoreFrontInterface

proc newSearchRequest*(storeFront: StoreFrontInterface, searchParams: SearchParams, xslFile: string, contentType: string, propertiesHashMap: HashMap, pageContext: PageContext): SearchRequest
proc initSearchRequest*(this: SearchRequest, storeFront: StoreFrontInterface, searchParams: SearchParams, xslFile: string, contentType: string, propertiesHashMap: HashMap, pageContext: PageContext)
method setStoreFront*(this: SearchRequest, storeFront: StoreFrontInterface) {.base.}
method setParams*(this: SearchRequest, searchParams: SearchParams) {.base.}
method setXslFile*(this: SearchRequest, value: string) {.base.}
method setFileBaseName*(this: SearchRequest, value: string) {.base.}
method setContentType*(this: SearchRequest, value: string) {.base.}
method getStoreFront*(this: SearchRequest): StoreFrontInterface {.base, discardable.}
method getParams*(this: SearchRequest): SearchParams {.base, discardable.}
method getXslFile*(this: SearchRequest): string {.base, discardable.}
method getFileBaseName*(this: SearchRequest): string {.base, discardable.}
method getContentType*(this: SearchRequest): string {.base, discardable.}
method getFileBaseNameNode*(this: SearchRequest, document: Document): Node {.base, discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/control/search/SearchData as SearchDataModule
export SearchDataModule


# Java field initializers run after the base initializer
proc initFieldsSearchRequest(this: SearchRequest) =
    
    
    
    
    
    discard

proc initSearchRequest*(this: SearchRequest, storeFront: StoreFrontInterface, searchParams: SearchParams, xslFile: string, contentType: string, propertiesHashMap: HashMap, pageContext: PageContext) =
        initAbContext(this, propertiesHashMap, pageContext)
        this.initFieldsSearchRequest()
        this.storeFront = storeFront
        this.searchParams = searchParams
        this.xslFile = xslFile
        this.pageName = this.pageName
        this.contentType = contentType

proc newSearchRequest*(storeFront: StoreFrontInterface, searchParams: SearchParams, xslFile: string, contentType: string, propertiesHashMap: HashMap, pageContext: PageContext): SearchRequest =
    result = jnewNamed(SearchRequest(), "org.allbinary.logic.control.search.SearchRequest")
    initSearchRequest(result, storeFront, searchParams, xslFile, contentType, propertiesHashMap, pageContext)

method setStoreFront*(this: SearchRequest, storeFront: StoreFrontInterface) {.base.} =
        this.storeFront = storeFront

method setParams*(this: SearchRequest, searchParams: SearchParams) {.base.} =
        this.searchParams = searchParams

method setXslFile*(this: SearchRequest, value: string) {.base.} =
        this.xslFile = value

method setFileBaseName*(this: SearchRequest, value: string) {.base.} =
        this.pageName = value

method setContentType*(this: SearchRequest, value: string) {.base.} =
        this.contentType = value

method getStoreFront*(this: SearchRequest): StoreFrontInterface {.base, discardable.} =
        return this.storeFront

method getParams*(this: SearchRequest): SearchParams {.base, discardable.} =
        return this.searchParams

method getXslFile*(this: SearchRequest): string {.base, discardable.} =
        return this.xslFile

method getFileBaseName*(this: SearchRequest): string {.base, discardable.} =
        return this.pageName

method getContentType*(this: SearchRequest): string {.base, discardable.} =
        return this.contentType

method getFileBaseNameNode*(this: SearchRequest, document: Document): Node {.base, discardable.} =
        return ModDomHelper.createNameValueNodes(document, SearchData.FILENAME, this.getFileBaseName())

when declared(newSearchRequestHook6):
    newSearchRequestHook6 = proc (storeFront: StoreFrontInterface, searchParams: SearchParams, xslFile: string, contentType: string, propertiesHashMap: HashMap, pageContext: PageContext): AbContext = newSearchRequest(storeFront, searchParams, xslFile, contentType, propertiesHashMap, pageContext)


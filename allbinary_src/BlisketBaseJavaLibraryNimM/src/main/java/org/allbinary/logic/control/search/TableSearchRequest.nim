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
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/control/search/SearchParams as SearchParamsModule
export SearchParamsModule

type
    TableSearchRequest* = ref object of JObject
        xslFile*: string
        pageName*: string
        contentType*: string
        keywords*: string
        searchParams*: SearchParams

proc newTableSearchRequest*(keywords: string, searchParams: SearchParams, xslFile: string, contentType: string): TableSearchRequest
proc initTableSearchRequest*(this: TableSearchRequest, keywords: string, searchParams: SearchParams, xslFile: string, contentType: string)
method setKeywords*(this: TableSearchRequest, value: string) {.base.}
method setParams*(this: TableSearchRequest, searchParams: SearchParams) {.base.}
method setXslFile*(this: TableSearchRequest, value: string) {.base.}
method setFileBaseName*(this: TableSearchRequest, value: string) {.base.}
method setContentType*(this: TableSearchRequest, value: string) {.base.}
method getKeywords*(this: TableSearchRequest): string {.base, discardable.}
method getParams*(this: TableSearchRequest): SearchParams {.base, discardable.}
method getXslFile*(this: TableSearchRequest): string {.base, discardable.}
method getFileBaseName*(this: TableSearchRequest): string {.base, discardable.}
method getContentType*(this: TableSearchRequest): string {.base, discardable.}
method getFileBaseNameNode*(this: TableSearchRequest, document: Document): Node {.base, discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/globals/FREEBLISKET_PATH_GLOBALS as FREEBLISKET_PATH_GLOBALSModule
export FREEBLISKET_PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/control/search/SearchData as SearchDataModule
export SearchDataModule


# Java field initializers run after the base initializer
proc initFieldsTableSearchRequest(this: TableSearchRequest) =
    
    
    
    
    
    discard

proc initTableSearchRequest*(this: TableSearchRequest, keywords: string, searchParams: SearchParams, xslFile: string, contentType: string) =
        this.initFieldsTableSearchRequest()
        this.keywords = keywords
        this.searchParams = searchParams
        this.xslFile = xslFile
        this.pageName = this.pageName
        this.contentType = contentType

proc newTableSearchRequest*(keywords: string, searchParams: SearchParams, xslFile: string, contentType: string): TableSearchRequest =
    result = jnewNamed(TableSearchRequest(), "org.allbinary.logic.control.search.TableSearchRequest")
    initTableSearchRequest(result, keywords, searchParams, xslFile, contentType)

method setKeywords*(this: TableSearchRequest, value: string) {.base.} =
        this.keywords = value

method setParams*(this: TableSearchRequest, searchParams: SearchParams) {.base.} =
        this.searchParams = searchParams

method setXslFile*(this: TableSearchRequest, value: string) {.base.} =
        this.xslFile = value

method setFileBaseName*(this: TableSearchRequest, value: string) {.base.} =
        this.pageName = value

method setContentType*(this: TableSearchRequest, value: string) {.base.} =
        this.contentType = value

method getKeywords*(this: TableSearchRequest): string {.base, discardable.} =
        return this.keywords

method getParams*(this: TableSearchRequest): SearchParams {.base, discardable.} =
        return this.searchParams

method getXslFile*(this: TableSearchRequest): string {.base, discardable.} =
        var path: string = jstr(jstr(URLGLOBALS.getMainPath()) & jstr(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)) & jstr(this.xslFile)
        return path

method getFileBaseName*(this: TableSearchRequest): string {.base, discardable.} =
        return this.pageName

method getContentType*(this: TableSearchRequest): string {.base, discardable.} =
        return this.contentType

method getFileBaseNameNode*(this: TableSearchRequest, document: Document): Node {.base, discardable.} =
        return ModDomHelper.createNameValueNodes(document, SearchData.FILENAME, this.getFileBaseName())


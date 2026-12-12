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
# package org.allbinary.data.tree.dom.document

{.warning[UnusedImport]: off.}
import allbinary_java

type
    DocumentToNode* = ref object of JObject

proc newDocumentToNode*(): DocumentToNode
proc initDocumentToNode*(this: DocumentToNode)
proc convertDocumentToNodeString*(t: typedesc[DocumentToNode], documentString: string): string {.discardable.}
proc removeXmlDefinitionFromDocumentString*(t: typedesc[DocumentToNode], documentString: string): string {.discardable.}
proc remove*(t: typedesc[DocumentToNode], documentString: string, start: string, `end`: string): string {.discardable.}

var DocumentToNode_XMLROOTValue: string
var DocumentToNode_XMLROOTSet = false
var DocumentToNode_XMLROOTFailed = false
proc XMLROOT*(t: typedesc[DocumentToNode]): string =
    if not DocumentToNode_XMLROOTSet:
        DocumentToNode_XMLROOTSet = true
        try:
            DocumentToNode_XMLROOTValue = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>"
        except JException:
            DocumentToNode_XMLROOTFailed = true
            raise
    elif DocumentToNode_XMLROOTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DocumentToNode")
    DocumentToNode_XMLROOTValue

var DocumentToNode_XMLROOTSTARTValue: string
var DocumentToNode_XMLROOTSTARTSet = false
var DocumentToNode_XMLROOTSTARTFailed = false
proc XMLROOTSTART*(t: typedesc[DocumentToNode]): string =
    if not DocumentToNode_XMLROOTSTARTSet:
        DocumentToNode_XMLROOTSTARTSet = true
        try:
            DocumentToNode_XMLROOTSTARTValue = "<?xml"
        except JException:
            DocumentToNode_XMLROOTSTARTFailed = true
            raise
    elif DocumentToNode_XMLROOTSTARTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DocumentToNode")
    DocumentToNode_XMLROOTSTARTValue

var DocumentToNode_XMLROOTENDValue: string
var DocumentToNode_XMLROOTENDSet = false
var DocumentToNode_XMLROOTENDFailed = false
proc XMLROOTEND*(t: typedesc[DocumentToNode]): string =
    if not DocumentToNode_XMLROOTENDSet:
        DocumentToNode_XMLROOTENDSet = true
        try:
            DocumentToNode_XMLROOTENDValue = "?>"
        except JException:
            DocumentToNode_XMLROOTENDFailed = true
            raise
    elif DocumentToNode_XMLROOTENDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DocumentToNode")
    DocumentToNode_XMLROOTENDValue

var DocumentToNode_XMLJSPROOTSTARTValue: string
var DocumentToNode_XMLJSPROOTSTARTSet = false
var DocumentToNode_XMLJSPROOTSTARTFailed = false
proc XMLJSPROOTSTART*(t: typedesc[DocumentToNode]): string =
    if not DocumentToNode_XMLJSPROOTSTARTSet:
        DocumentToNode_XMLJSPROOTSTARTSet = true
        try:
            DocumentToNode_XMLJSPROOTSTARTValue = "<jsp:root"
        except JException:
            DocumentToNode_XMLJSPROOTSTARTFailed = true
            raise
    elif DocumentToNode_XMLJSPROOTSTARTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DocumentToNode")
    DocumentToNode_XMLJSPROOTSTARTValue

var DocumentToNode_XMLENDValue: string
var DocumentToNode_XMLENDSet = false
var DocumentToNode_XMLENDFailed = false
proc XMLEND*(t: typedesc[DocumentToNode]): string =
    if not DocumentToNode_XMLENDSet:
        DocumentToNode_XMLENDSet = true
        try:
            DocumentToNode_XMLENDValue = ">"
        except JException:
            DocumentToNode_XMLENDFailed = true
            raise
    elif DocumentToNode_XMLENDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DocumentToNode")
    DocumentToNode_XMLENDValue

var DocumentToNode_XMLJSPROOTENDSTARTValue: string
var DocumentToNode_XMLJSPROOTENDSTARTSet = false
var DocumentToNode_XMLJSPROOTENDSTARTFailed = false
proc XMLJSPROOTENDSTART*(t: typedesc[DocumentToNode]): string =
    if not DocumentToNode_XMLJSPROOTENDSTARTSet:
        DocumentToNode_XMLJSPROOTENDSTARTSet = true
        try:
            DocumentToNode_XMLJSPROOTENDSTARTValue = "</jsp:root"
        except JException:
            DocumentToNode_XMLJSPROOTENDSTARTFailed = true
            raise
    elif DocumentToNode_XMLJSPROOTENDSTARTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DocumentToNode")
    DocumentToNode_XMLJSPROOTENDSTARTValue

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/regex/replace/Replace as ReplaceModule
export ReplaceModule


proc initDocumentToNode*(this: DocumentToNode) =
        discard
        discard

proc newDocumentToNode*(): DocumentToNode =
    result = jnewNamed(DocumentToNode(), "org.allbinary.data.tree.dom.document.DocumentToNode")
    initDocumentToNode(result)

proc convertDocumentToNodeString*(t: typedesc[DocumentToNode], documentString: string): string {.discardable.} =
        var documentString = documentString
        documentString = DocumentToNode.remove(documentString, DocumentToNode.XMLJSPROOTSTART, DocumentToNode.XMLEND)
        documentString = DocumentToNode.remove(documentString, DocumentToNode.XMLJSPROOTENDSTART, DocumentToNode.XMLEND)
        var replaceXmlRoot: Replace = newReplace(DocumentToNode.XMLROOT, StringUtil.getInstance().EMPTY_STRING)
        return replaceXmlRoot.all(documentString)

proc removeXmlDefinitionFromDocumentString*(t: typedesc[DocumentToNode], documentString: string): string {.discardable.} =
        return DocumentToNode.remove(documentString, DocumentToNode.XMLROOTSTART, DocumentToNode.XMLROOTEND)

proc remove*(t: typedesc[DocumentToNode], documentString: string, start: string, `end`: string): string {.discardable.} =
        var startIndex: int32 = 0
        while (jAssign(startIndex, jIndexOf(documentString, start))) != -1:
            if startIndex >= 0:
                var endIndex: int32 = jIndexOf(documentString, `end`, startIndex)
                if endIndex >= 0:
                    var startString: string = jSubstring(documentString, 0, startIndex)
                    var resultString: string = jSubstring(documentString, endIndex +% 1)
                    return jstr(startString) & jstr(resultString)
        return documentString

when defined(jStaticCheck):
    proc jStaticCheckDocumentToNode() {.used.} =
        discard DocumentToNode.convertDocumentToNodeString(default(string))
        discard DocumentToNode.removeXmlDefinitionFromDocumentString(default(string))
        discard DocumentToNode.remove(default(string), default(string), default(string))



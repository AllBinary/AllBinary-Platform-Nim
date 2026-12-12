#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.apache.xmlrpc

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/apache/xmlrpc/XmlRpcHandler as XmlRpcHandlerModule
export XmlRpcHandlerModule

type
    NullXmlRpcHandler* = ref object of XmlRpcHandler

proc newNullXmlRpcHandler*(): NullXmlRpcHandler
method execute*(this: NullXmlRpcHandler, `method`: string, params: BasicArrayList): JObject {.discardable.}

import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule

var NullXmlRpcHandler_NULL_XML_RPC_HANDLERStaticValue: NullXmlRpcHandler
var NullXmlRpcHandler_NULL_XML_RPC_HANDLERStaticSet = false
var NullXmlRpcHandler_NULL_XML_RPC_HANDLERStaticFailed = false
proc NULL_XML_RPC_HANDLERStatic*(t: typedesc[NullXmlRpcHandler]): NullXmlRpcHandler =
    if not NullXmlRpcHandler_NULL_XML_RPC_HANDLERStaticSet:
        NullXmlRpcHandler_NULL_XML_RPC_HANDLERStaticSet = true
        try:
            NullXmlRpcHandler_NULL_XML_RPC_HANDLERStaticValue = newNullXmlRpcHandler()
        except JException:
            NullXmlRpcHandler_NULL_XML_RPC_HANDLERStaticFailed = true
            raise
    elif NullXmlRpcHandler_NULL_XML_RPC_HANDLERStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullXmlRpcHandler")
    NullXmlRpcHandler_NULL_XML_RPC_HANDLERStaticValue


proc initNullXmlRpcHandler*(this: NullXmlRpcHandler) =
    discard

proc newNullXmlRpcHandler*(): NullXmlRpcHandler =
    result = jnewNamed(NullXmlRpcHandler(), "org.apache.xmlrpc.NullXmlRpcHandler")
    initNullXmlRpcHandler(result)

method execute*(this: NullXmlRpcHandler, `method`: string, params: BasicArrayList): JObject {.discardable.} =
        return NullUtil.getInstance().NULL_OBJECT

when defined(jStaticCheck):
    proc jStaticCheckNullXmlRpcHandler() {.used.} =
        discard NullXmlRpcHandler.NULL_XML_RPC_HANDLERStatic


when defined(jClinits):
    proc jclinitNullXmlRpcHandler*() =
        discard NullXmlRpcHandler.NULL_XML_RPC_HANDLERStatic



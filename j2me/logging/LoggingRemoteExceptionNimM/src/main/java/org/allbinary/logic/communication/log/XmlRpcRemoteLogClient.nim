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
# package org.allbinary.logic.communication.log

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import org/allbinary/logic/communication/xmlrpc/XmlRpcAbeClient as XmlRpcAbeClientModule
export XmlRpcAbeClientModule
import org/allbinary/logic/system/security/crypt/jcehelper/NoCrypt as NoCryptModule
export NoCryptModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule

type
    XmlRpcRemoteLogClient* = ref object of XmlRpcAbeClient
        noCrypt*: NoCrypt

proc newXmlRpcRemoteLogClient*(clientInfo: AbeClientInformationInterface): XmlRpcRemoteLogClient
proc initXmlRpcRemoteLogClient*(this: XmlRpcRemoteLogClient, clientInfo: AbeClientInformationInterface)
method get*(this: XmlRpcRemoteLogClient, anyType: JObject): JObject {.discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/apache/xmlrpc/XmlRpcClient as XmlRpcClientModule
export XmlRpcClientModule
import org/apache/xmlrpc/XmlRpcException as XmlRpcExceptionModule
export XmlRpcExceptionModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule


# Java field initializers run after the base initializer
proc initFieldsXmlRpcRemoteLogClient(this: XmlRpcRemoteLogClient) =
    this.noCrypt = newNoCrypt()
    discard

proc initXmlRpcRemoteLogClient*(this: XmlRpcRemoteLogClient, clientInfo: AbeClientInformationInterface) =
        initXmlRpcAbeClient(this, clientInfo, "SSLLogServ.logUtil")
        this.initFieldsXmlRpcRemoteLogClient()

proc newXmlRpcRemoteLogClient*(clientInfo: AbeClientInformationInterface): XmlRpcRemoteLogClient =
    result = jnewNamed(XmlRpcRemoteLogClient(), "org.allbinary.logic.communication.log.XmlRpcRemoteLogClient")
    initXmlRpcRemoteLogClient(result, clientInfo)

method get*(this: XmlRpcRemoteLogClient, anyType: JObject): JObject {.discardable.} =
        try:
            var param: BasicArrayList = newBasicArrayListD()
            var serverUrl: string = this.getClientInfo().getLicenseServer(this.getServer())
            var index: int32 = jLastIndexOf(serverUrl, "/")
            serverUrl = jstr(jSubstring(serverUrl, 0, index +% 1)) & jstr("logservssl.php")
            let xmlRpcClient: XmlRpcClient = newXmlRpcClient(serverUrl)
            this.setClient(xmlRpcClient)
            xmlRpcClient.setBasicAuthentication(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING)
            var hashtable: ABHashtable = ABHashtable(JObject(anyType))
            param.add(hashtable)
            var jresult: JObject = xmlRpcClient.executeWithCrypt(this.getRemoteMethod(), param, this.noCrypt)
            echo jstr(jstr(jstr(CommonLabels.getInstance().RESULT_U) & jstr(CommonSeps.getInstance().NEW_LINE)) & jstr(jresult.toString()))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "IOException"):
                let e = jexception
                echo jstr("IOException Trying Other Servers")
                if (not e.getMessage().startsWith(this.HOST_NOT_RESOLVED)):
                    return this.tryAnother(anyType)
                else:
                    raise newJException("Exception", this.HOST_NOT_RESOLVED_MSG)
            elif jCatches(jexception, "XmlRpcException"):
                let e = XmlRpcException(jexception)
                return this.tryAnother(anyType)
            else:
                let e = jexception
                return this.tryAnother(anyType)

when declared(newXmlRpcRemoteLogClientHook1):
    newXmlRpcRemoteLogClientHook1 = proc (clientInfo: AbeClientInformationInterface): XmlRpcAbeClient = newXmlRpcRemoteLogClient(clientInfo)


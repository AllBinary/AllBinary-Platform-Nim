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
# package org.allbinary.logic.system.security.licensing.client

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import org/allbinary/init/crypt/jcehelper/CryptInterface as CryptInterfaceModule
export CryptInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/xmlrpc/XmlRpcAbeClient as XmlRpcAbeClientModule
export XmlRpcAbeClientModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule

type
    XmlRpcAbeLicenseRetrievalClient* = ref object of XmlRpcAbeClient
        logUtilOfXmlRpcAbeLicenseRetrievalClient*: LogUtil

proc newXmlRpcAbeLicenseRetrievalClient*(clientInfo: AbeClientInformationInterface): XmlRpcAbeLicenseRetrievalClient
proc initXmlRpcAbeLicenseRetrievalClient*(this: XmlRpcAbeLicenseRetrievalClient, clientInfo: AbeClientInformationInterface)
method get*(this: XmlRpcAbeLicenseRetrievalClient, anyType: JObject, cryptInterface: CryptInterface): JObject {.base, discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/java/exception/ExceptionUtil as ExceptionUtilModule
export ExceptionUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/security/licensing/AbeClientLicense as AbeClientLicenseModule
export AbeClientLicenseModule
import org/allbinary/logic/system/security/licensing/AbeLicenseInterface as AbeLicenseInterfaceModule
export AbeLicenseInterfaceModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/apache/xmlrpc/XmlRpcClient as XmlRpcClientModule
export XmlRpcClientModule
import org/apache/xmlrpc/XmlRpcException as XmlRpcExceptionModule
export XmlRpcExceptionModule


# Java field initializers run after the base initializer
proc initFieldsXmlRpcAbeLicenseRetrievalClient(this: XmlRpcAbeLicenseRetrievalClient) =
    this.logUtilOfXmlRpcAbeLicenseRetrievalClient = LogUtil.getInstance()
    discard

proc initXmlRpcAbeLicenseRetrievalClient*(this: XmlRpcAbeLicenseRetrievalClient, clientInfo: AbeClientInformationInterface) =
        initXmlRpcAbeClient(this, clientInfo, "LicServ.getLicense")
        this.initFieldsXmlRpcAbeLicenseRetrievalClient()

proc newXmlRpcAbeLicenseRetrievalClient*(clientInfo: AbeClientInformationInterface): XmlRpcAbeLicenseRetrievalClient =
    result = jnewNamed(XmlRpcAbeLicenseRetrievalClient(), "org.allbinary.logic.system.security.licensing.client.XmlRpcAbeLicenseRetrievalClient")
    initXmlRpcAbeLicenseRetrievalClient(result, clientInfo)

method get*(this: XmlRpcAbeLicenseRetrievalClient, anyType: JObject, cryptInterface: CryptInterface): JObject {.base, discardable.} =
        try:
            let server: string = this.getClientInfo().getLicenseServer(this.getServer())
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.TRYING)
            stringBuffer.appendint(this.getServer())
            stringBuffer.append(this.SEP)
            stringBuffer.append(server)
            this.logUtilOfXmlRpcAbeLicenseRetrievalClient.putF(jstr(CommonLabels.getInstance().START_LABEL) & jstr(stringBuffer.toString()), this, this.commonStrings.GET)
            let param: BasicArrayList = newBasicArrayListD()
            let xmlRpcClient: XmlRpcClient = newXmlRpcClient(server)
            this.setClient(xmlRpcClient)
            xmlRpcClient.setBasicAuthentication(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING)
            let hashtable: ABHashtable = this.getClientInfo().toHashtable()
            this.logUtilOfXmlRpcAbeLicenseRetrievalClient.putF(jstr(this.CLIENT_INFO) & jstr(hashtable.toString()), this, this.commonStrings.GET)
            param.add(hashtable)
            let jresult: JObject = xmlRpcClient.executeWithCrypt(this.getRemoteMethod(), param, cryptInterface)
            this.logUtilOfXmlRpcAbeLicenseRetrievalClient.putF(jstr(this.RESULT) & jstr(jresult.toString()), this, this.commonStrings.GET)
            let resultHashtable: ABHashtable = ABHashtable(JObject(jresult))
            if (not AbeClientLicense.hasRequiredKeys(resultHashtable)):
                this.logUtilOfXmlRpcAbeLicenseRetrievalClient.putF(this.INVALID, this, this.commonStrings.GET)
                return this.tryAnother(anyType)
            let abeLicenseInterface: AbeLicenseInterface = newAbeClientLicense(resultHashtable)
            this.logUtilOfXmlRpcAbeLicenseRetrievalClient.putF(jstr(this.commonStrings.END) & jstr(stringBuffer.toString()), this, this.commonStrings.GET)
            XmlRpcAbeClient.isOnline = true
            return abeLicenseInterface
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "IOException"):
                let e = jexception
                this.logUtilOfXmlRpcAbeLicenseRetrievalClient.put(this.EXCEPTION_IN_CLIENT, this, this.commonStrings.GET, e)
                this.logUtilOfXmlRpcAbeLicenseRetrievalClient.putF(jstr(this.TRYING_OTHER_SERVERS) & jstr(ExceptionUtil.getInstance().getStackTrace(e)), this, this.commonStrings.GET)
                if (not e.getMessage().startsWith(this.HOST_NOT_RESOLVED)):
                    return this.tryAnother(anyType)
                else:
                    XmlRpcAbeClient.isOnline = false
                    raise newJException("Exception", this.HOST_NOT_RESOLVED_MSG)
            elif jCatches(jexception, "XmlRpcException"):
                let e = XmlRpcException(jexception)
                this.logUtilOfXmlRpcAbeLicenseRetrievalClient.put(this.SERVER_REPORTED_ERROR, this, this.commonStrings.GET, e)
                return this.tryAnother(anyType)
            else:
                let e = jexception
                this.logUtilOfXmlRpcAbeLicenseRetrievalClient.put(this.UNKNOWN_ERROR, this, this.commonStrings.GET, e)
                return this.tryAnother(anyType)

when declared(newXmlRpcAbeLicenseRetrievalClientHook1):
    newXmlRpcAbeLicenseRetrievalClientHook1 = proc (clientInfo: AbeClientInformationInterface): XmlRpcAbeClient = newXmlRpcAbeLicenseRetrievalClient(clientInfo)


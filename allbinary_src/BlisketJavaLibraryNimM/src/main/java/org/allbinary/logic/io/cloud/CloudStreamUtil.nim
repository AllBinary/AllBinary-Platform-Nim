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
# package org.allbinary.logic.io

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/InputStream as InputStreamModule
export InputStreamModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule

type
    CloudStreamUtil* = ref object of JObject
        logUtil*: LogUtil

proc newCloudStreamUtil*(): CloudStreamUtil
proc getInstance*(t: typedesc[CloudStreamUtil]): CloudStreamUtil {.discardable.}
method getFile*(this: CloudStreamUtil, file: AbFile): InputStream {.base, discardable.}
method getFileAnyWhere*(this: CloudStreamUtil, file: AbFile): InputStream {.base, discardable.}
method getFileLocal*(this: CloudStreamUtil, file: AbFile): InputStream {.base, discardable.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/io/AbFileInputStream as AbFileInputStreamModule
export AbFileInputStreamModule
import org/allbinary/logic/io/AbFileLocalInputStream as AbFileLocalInputStreamModule
export AbFileLocalInputStreamModule

var CloudStreamUtil_instanceValue: CloudStreamUtil
var CloudStreamUtil_instanceSet = false
var CloudStreamUtil_instanceFailed = false
proc instance*(t: typedesc[CloudStreamUtil]): CloudStreamUtil =
    if not CloudStreamUtil_instanceSet:
        CloudStreamUtil_instanceSet = true
        try:
            CloudStreamUtil_instanceValue = newCloudStreamUtil()
        except JException:
            CloudStreamUtil_instanceFailed = true
            raise
    elif CloudStreamUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CloudStreamUtil")
    CloudStreamUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsCloudStreamUtil(this: CloudStreamUtil) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initCloudStreamUtil*(this: CloudStreamUtil) =
    this.initFieldsCloudStreamUtil()

proc newCloudStreamUtil*(): CloudStreamUtil =
    result = jnewNamed(CloudStreamUtil(), "org.allbinary.logic.io.CloudStreamUtil")
    initCloudStreamUtil(result)

proc getInstance*(t: typedesc[CloudStreamUtil]): CloudStreamUtil {.discardable.} =
        return CloudStreamUtil.instance

method getFile*(this: CloudStreamUtil, file: AbFile): InputStream {.base, discardable.} =
        var inputStream: InputStream = AbFileInputStream.createFromAbFile(file)
        var available: int32 = inputStream.available()
        if available > 0:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("Cloud File Bytes: ") & jstr(available), this, "processRequest()")
        return inputStream

method getFileAnyWhere*(this: CloudStreamUtil, file: AbFile): InputStream {.base, discardable.} =
        var inputStream: InputStream = newAbFileLocalInputStream(file)
        var available: int32 = inputStream.available()
        if available > 0:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("Local File Bytes: ") & jstr(available), this, "processRequest()")
        else:
            inputStream = AbFileInputStream.createFromAbFile(file)
            available = inputStream.available()
            if available > 0:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                    this.logUtil.putF(jstr("Cloud File Bytes: ") & jstr(available), this, "processRequest()")
        return inputStream

method getFileLocal*(this: CloudStreamUtil, file: AbFile): InputStream {.base, discardable.} =
        var inputStream: InputStream = newAbFileLocalInputStream(file)
        var available: int32 = inputStream.available()
        if available > 0:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("Local File Bytes: ") & jstr(available), this, "processRequest()")
        return inputStream

when defined(jStaticCheck):
    proc jStaticCheckCloudStreamUtil() {.used.} =
        discard CloudStreamUtil.getInstance()
        discard CloudStreamUtil.instance


when defined(jClinits):
    proc jclinitCloudStreamUtil*() =
        discard CloudStreamUtil.instance



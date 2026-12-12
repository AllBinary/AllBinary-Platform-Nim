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
# package org.allbinary.logic.system.security

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/ByteArrayOutputStream as ByteArrayOutputStreamModule
export ByteArrayOutputStreamModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule

type
    AbCryptUtil* = ref object of JObject
        streamUtil*: StreamUtil

proc newAbCryptUtil*(): AbCryptUtil
proc initAbCryptUtil*(this: AbCryptUtil)
proc getInstance*(t: typedesc[AbCryptUtil]): AbCryptUtil {.discardable.}
method decrypt*(this: AbCryptUtil, inputStream: InputStream, key: string): JArray[int8] {.base, discardable.}

import org/allbinary/logic/system/security/crypt/jcehelper/AbCrypt as AbCryptModule
export AbCryptModule
import org/allbinary/logic/system/security/crypt/jcehelper/KeySpecFactory as KeySpecFactoryModule
export KeySpecFactoryModule

var AbCryptUtil_instanceValue: AbCryptUtil
var AbCryptUtil_instanceSet = false
var AbCryptUtil_instanceFailed = false
proc instance*(t: typedesc[AbCryptUtil]): AbCryptUtil =
    if not AbCryptUtil_instanceSet:
        AbCryptUtil_instanceSet = true
        try:
            AbCryptUtil_instanceValue = newAbCryptUtil()
        except JException:
            AbCryptUtil_instanceFailed = true
            raise
    elif AbCryptUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AbCryptUtil")
    AbCryptUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAbCryptUtil(this: AbCryptUtil) =
    this.streamUtil = StreamUtil.getInstance()
    discard

proc getInstance*(t: typedesc[AbCryptUtil]): AbCryptUtil {.discardable.} =
        return AbCryptUtil.instance

proc initAbCryptUtil*(this: AbCryptUtil) =
        this.initFieldsAbCryptUtil()
        discard

proc newAbCryptUtil*(): AbCryptUtil =
    result = jnewNamed(AbCryptUtil(), "org.allbinary.logic.system.security.AbCryptUtil")
    initAbCryptUtil(result)

method decrypt*(this: AbCryptUtil, inputStream: InputStream, key: string): JArray[int8] {.base, discardable.} =
        var outputStream: ByteArrayOutputStream = nil
        try:
            outputStream = ByteArrayOutputStream(JObject(this.streamUtil.get(inputStream, newByteArrayOutputStream(), newJArray[int8](16384, default(int8)))))
            let abCrypt: AbCrypt = newAbCrypt(KeySpecFactory.getInstance().DESEDE)
            abCrypt.init(key)
            return abCrypt.decrypt(outputStream.toByteArray())
        finally:
            this.streamUtil.close(outputStream)
            this.streamUtil.close(inputStream)

when defined(jStaticCheck):
    proc jStaticCheckAbCryptUtil() {.used.} =
        discard AbCryptUtil.getInstance()
        discard AbCryptUtil.instance


when defined(jClinits):
    proc jclinitAbCryptUtil*() =
        discard AbCryptUtil.instance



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
# package org.allbinary.logic.system.security.crypt.jcehelper

{.warning[UnusedImport]: off.}
import allbinary_java
import java/security/Provider as ProviderModule
export ProviderModule
import java/security/Security as SecurityModule
export SecurityModule
import java/security/spec/KeySpec as KeySpecModule
export KeySpecModule
import javax/crypto/Cipher as CipherModule
export CipherModule
import javax/crypto/SecretKey as SecretKeyModule
export SecretKeyModule
import javax/crypto/SecretKeyFactory as SecretKeyFactoryModule
export SecretKeyFactoryModule
import org/allbinary/init/crypt/jcehelper/CryptInterface as CryptInterfaceModule
export CryptInterfaceModule

type
    AbBasicCrypt* = ref object of CryptInterface
        cipher*: Cipher
        secretKey*: SecretKey
        algorithm*: string
        key*: JArray[int8]

proc newAbBasicCrypt*(algorithm: string, key: string): AbBasicCrypt
proc initAbBasicCrypt*(this: AbBasicCrypt, algorithm: string, key: string)
method init*(this: AbBasicCrypt) {.base.}
method encrypt*(this: AbBasicCrypt, array: JArray[int8]): JArray[int8] {.discardable.}
method decrypt*(this: AbBasicCrypt, array: JArray[int8]): JArray[int8] {.discardable.}

import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import com/sun/crypto/provider/SunJCE as SunJCEModule
export SunJCEModule
import org/allbinary/logic/system/security/crypt/jcehelper/KeySpecFactory as KeySpecFactoryModule
export KeySpecFactoryModule


# Java field initializers run after the base initializer
proc initFieldsAbBasicCrypt(this: AbBasicCrypt) =
    
    
    this.algorithm = ""
    
    discard

proc initAbBasicCrypt*(this: AbBasicCrypt, algorithm: string, key: string) =
        this.initFieldsAbBasicCrypt()
        try:
            this.algorithm = algorithm
            this.key = jGetBytes(key)
            this.init()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, "AbCrypt(alg,key)", e)

proc newAbBasicCrypt*(algorithm: string, key: string): AbBasicCrypt =
    result = jnewNamed(AbBasicCrypt(), "org.allbinary.logic.system.security.crypt.jcehelper.AbBasicCrypt")
    initAbBasicCrypt(result, algorithm, key)

method init*(this: AbBasicCrypt) {.base.} =
        try:
            var sunJce: Provider = newSunJCE()
            Security.addProvider(sunJce)
            var keySpec: KeySpec = KeySpecFactory.getInstance().getInstance(this.algorithm, this.key)
            var keyFactory: SecretKeyFactory = SecretKeyFactory.getInstance(this.algorithm)
            this.secretKey = keyFactory.generateSecret(keySpec)
            this.cipher = Cipher.getInstance(this.algorithm)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            PreLogUtil.putOE("init Failed", this, commonStrings.INIT, e)

method encrypt*(this: AbBasicCrypt, array: JArray[int8]): JArray[int8] {.discardable.} =
        try:
            this.cipher.init(Cipher.ENCRYPT_MODE, this.secretKey)
            var ivArray: JArray[int8] = this.secretKey.getEncoded()
            var encrypted: JArray[int8] = this.cipher.doFinal(array)
            var jresult: JArray[int8] = newJArray[int8](ivArray.length +% encrypted.length, default(int8))
            PreLogUtil.put(jstr("ivArray Length: ") & jstr(ivArray.length), this, "encrypt")
            block:
                var index: int32 = 0
                while index < ivArray.length:
                    defer: index = index +% 1
                    jresult[index] = ivArray[index]
            block:
                var index: int32 = 0
                while index < encrypted.length:
                    defer: index = index +% 1
                    jresult[index +% ivArray.length] = encrypted[index]
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            PreLogUtil.putOE("Encrypt Failed", this, "encrypt", e)
            return nil

method decrypt*(this: AbBasicCrypt, array: JArray[int8]): JArray[int8] {.discardable.} =
        try:
            this.cipher.init(Cipher.DECRYPT_MODE, this.secretKey)
            var ivArray: JArray[int8] = newJArray[int8](8, default(int8))
            block:
                var index: int32 = 0
                while index < 8:
                    defer: index = index +% 1
                    ivArray[index] = array[index]
            PreLogUtil.put(jstr("ivArray Length: ") & jstr(ivArray.length), this, "encrypt")
            var jresult: JArray[int8] = newJArray[int8](array.length -% ivArray.length, default(int8))
            block:
                var index: int32 = ivArray.length
                while index < array.length:
                    defer: index = index +% 1
                    jresult[index -% ivArray.length] = array[index]
            var decrypted: JArray[int8] = this.cipher.doFinal(jresult)
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            PreLogUtil.putOE("decrypt Failed", this, "decrypt", e)
            return nil


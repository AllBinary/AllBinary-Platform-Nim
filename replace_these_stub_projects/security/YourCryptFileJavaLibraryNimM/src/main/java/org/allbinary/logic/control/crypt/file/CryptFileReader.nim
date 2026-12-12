# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt.file

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/InputStream as InputStreamModule
export InputStreamModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule

type
    CryptFileReader* = ref object of JObject

proc newCryptFileReader*(decryptedExtension: string, encryptedExtension: string): CryptFileReader
proc initCryptFileReader*(this: CryptFileReader, decryptedExtension: string, encryptedExtension: string)
method get*(this: CryptFileReader, fileAbPath: AbPath): string {.base, discardable.}
method getInputStream*(this: CryptFileReader, fileAbPath: AbPath): InputStream {.base, discardable.}



proc initCryptFileReader*(this: CryptFileReader, decryptedExtension: string, encryptedExtension: string) =
        discard
        discard

proc newCryptFileReader*(decryptedExtension: string, encryptedExtension: string): CryptFileReader =
    result = jnewNamed(CryptFileReader(), "org.allbinary.logic.control.crypt.file.CryptFileReader")
    initCryptFileReader(result, decryptedExtension, encryptedExtension)

method get*(this: CryptFileReader, fileAbPath: AbPath): string {.base, discardable.} =
        return ""

method getInputStream*(this: CryptFileReader, fileAbPath: AbPath): InputStream {.base, discardable.} =
        return nil


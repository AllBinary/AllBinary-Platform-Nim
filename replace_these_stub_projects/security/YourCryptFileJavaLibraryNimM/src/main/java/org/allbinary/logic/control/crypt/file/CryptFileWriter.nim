# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt.file

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    CryptFileWriter* = ref object of JObject

proc newCryptFileWriter*(decryptedExtension: string, encryptedExtension: string): CryptFileWriter
proc initCryptFileWriter*(this: CryptFileWriter, decryptedExtension: string, encryptedExtension: string)
method write*(this: CryptFileWriter, fileAbPath: AbPath, document: Document) {.base.}



proc initCryptFileWriter*(this: CryptFileWriter, decryptedExtension: string, encryptedExtension: string) =
        discard
        discard

proc newCryptFileWriter*(decryptedExtension: string, encryptedExtension: string): CryptFileWriter =
    result = jnewNamed(CryptFileWriter(), "org.allbinary.logic.control.crypt.file.CryptFileWriter")
    initCryptFileWriter(result, decryptedExtension, encryptedExtension)

method write*(this: CryptFileWriter, fileAbPath: AbPath, document: Document) {.base.} =
        discard


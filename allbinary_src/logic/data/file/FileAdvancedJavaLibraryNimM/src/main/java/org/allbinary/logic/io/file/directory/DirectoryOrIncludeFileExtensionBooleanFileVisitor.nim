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
# package org.allbinary.logic.io.file.directory

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/file/visitor/IncludeFileExtensionsBooleanFileVisitor as IncludeFileExtensionsBooleanFileVisitorModule
export IncludeFileExtensionsBooleanFileVisitorModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    DirectoryOrIncludeFileExtensionBooleanFileVisitor* = ref object of IncludeFileExtensionsBooleanFileVisitor
        includesString*: string

proc newDirectoryOrIncludeFileExtensionBooleanFileVisitor*(filterStringBasicArrayList: BasicArrayList): DirectoryOrIncludeFileExtensionBooleanFileVisitor
proc newDirectoryOrIncludeFileExtensionBooleanFileVisitor*(filterStringBasicArrayList: BasicArrayList, includesString: string): DirectoryOrIncludeFileExtensionBooleanFileVisitor
proc initDirectoryOrIncludeFileExtensionBooleanFileVisitor*(this: DirectoryOrIncludeFileExtensionBooleanFileVisitor, filterStringBasicArrayList: BasicArrayList)
proc initDirectoryOrIncludeFileExtensionBooleanFileVisitor*(this: DirectoryOrIncludeFileExtensionBooleanFileVisitor, filterStringBasicArrayList: BasicArrayList, includesString: string)
method visit*(this: DirectoryOrIncludeFileExtensionBooleanFileVisitor, file: AbFile): bool {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsDirectoryOrIncludeFileExtensionBooleanFileVisitor(this: DirectoryOrIncludeFileExtensionBooleanFileVisitor) =
    
    discard

proc initDirectoryOrIncludeFileExtensionBooleanFileVisitor*(this: DirectoryOrIncludeFileExtensionBooleanFileVisitor, filterStringBasicArrayList: BasicArrayList) =
        initIncludeFileExtensionsBooleanFileVisitor(this, filterStringBasicArrayList)
        this.initFieldsDirectoryOrIncludeFileExtensionBooleanFileVisitor()
        this.includesString = nil

proc newDirectoryOrIncludeFileExtensionBooleanFileVisitor*(filterStringBasicArrayList: BasicArrayList): DirectoryOrIncludeFileExtensionBooleanFileVisitor =
    result = jnewNamed(DirectoryOrIncludeFileExtensionBooleanFileVisitor(), "org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionBooleanFileVisitor")
    initDirectoryOrIncludeFileExtensionBooleanFileVisitor(result, filterStringBasicArrayList)

proc initDirectoryOrIncludeFileExtensionBooleanFileVisitor*(this: DirectoryOrIncludeFileExtensionBooleanFileVisitor, filterStringBasicArrayList: BasicArrayList, includesString: string) =
        initIncludeFileExtensionsBooleanFileVisitor(this, filterStringBasicArrayList)
        this.initFieldsDirectoryOrIncludeFileExtensionBooleanFileVisitor()
        this.includesString = includesString

proc newDirectoryOrIncludeFileExtensionBooleanFileVisitor*(filterStringBasicArrayList: BasicArrayList, includesString: string): DirectoryOrIncludeFileExtensionBooleanFileVisitor =
    result = jnewNamed(DirectoryOrIncludeFileExtensionBooleanFileVisitor(), "org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionBooleanFileVisitor")
    initDirectoryOrIncludeFileExtensionBooleanFileVisitor(result, filterStringBasicArrayList, includesString)

method visit*(this: DirectoryOrIncludeFileExtensionBooleanFileVisitor, file: AbFile): bool {.discardable.} =
        if file.isDirectory():
            return true
        if (jIsNil(this.includesString)) or file.getAbsolutePath().indexOf(this.includesString) >= 0:
            return procCall(IncludeFileExtensionsBooleanFileVisitor(this).visit(file))
        else:
            return false

when declared(newDirectoryOrIncludeFileExtensionBooleanFileVisitorHook1):
    newDirectoryOrIncludeFileExtensionBooleanFileVisitorHook1 = proc (filterStringBasicArrayList: BasicArrayList): IncludeFileExtensionsBooleanFileVisitor = newDirectoryOrIncludeFileExtensionBooleanFileVisitor(filterStringBasicArrayList)

when declared(newDirectoryOrIncludeFileExtensionBooleanFileVisitorHook2):
    newDirectoryOrIncludeFileExtensionBooleanFileVisitorHook2 = proc (filterStringBasicArrayList: BasicArrayList, includesString: string): IncludeFileExtensionsBooleanFileVisitor = newDirectoryOrIncludeFileExtensionBooleanFileVisitor(filterStringBasicArrayList, includesString)


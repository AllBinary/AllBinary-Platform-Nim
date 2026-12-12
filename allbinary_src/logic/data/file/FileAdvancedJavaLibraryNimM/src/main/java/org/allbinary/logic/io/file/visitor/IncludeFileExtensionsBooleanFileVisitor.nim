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
# package org.allbinary.logic.io.file.visitor

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/io/file/visitor/BooleanFileVisitor as BooleanFileVisitorModule
export BooleanFileVisitorModule

type
    IncludeFileExtensionsBooleanFileVisitor* = ref object of BooleanFileVisitor

proc newIncludeFileExtensionsBooleanFileVisitor*(filterStringBasicArrayList: BasicArrayList): IncludeFileExtensionsBooleanFileVisitor
proc initIncludeFileExtensionsBooleanFileVisitor*(this: IncludeFileExtensionsBooleanFileVisitor, filterStringBasicArrayList: BasicArrayList)
method visit*(this: IncludeFileExtensionsBooleanFileVisitor, file: AbFile): bool {.discardable.}
method visit*(this: IncludeFileExtensionsBooleanFileVisitor, file: AbFile, fileNameString: string): bool {.discardable.}



proc initIncludeFileExtensionsBooleanFileVisitor*(this: IncludeFileExtensionsBooleanFileVisitor, filterStringBasicArrayList: BasicArrayList) =
        initBooleanFileVisitor(this, filterStringBasicArrayList)

proc newIncludeFileExtensionsBooleanFileVisitor*(filterStringBasicArrayList: BasicArrayList): IncludeFileExtensionsBooleanFileVisitor =
    result = jnewNamed(IncludeFileExtensionsBooleanFileVisitor(), "org.allbinary.logic.io.file.visitor.IncludeFileExtensionsBooleanFileVisitor")
    initIncludeFileExtensionsBooleanFileVisitor(result, filterStringBasicArrayList)

method visit*(this: IncludeFileExtensionsBooleanFileVisitor, file: AbFile): bool {.discardable.} =
        if this.getFilterStringBasicArrayList().size() == 0:
            return false
        return procCall(BooleanFileVisitor(this).visit(file))

method visit*(this: IncludeFileExtensionsBooleanFileVisitor, file: AbFile, fileNameString: string): bool {.discardable.} =
        var fileNameAndExtension: string = file.getPath()
        if jLength(fileNameAndExtension) > jLength(fileNameString):
            var startIndex: int32 = jLength(fileNameAndExtension) -% jLength(fileNameString)
            var fileName: string = jSubstring(fileNameAndExtension, startIndex)
            if jCompareTo(fileName, fileNameString) == 0:
                return true
        return false

when declared(newIncludeFileExtensionsBooleanFileVisitorHook1):
    newIncludeFileExtensionsBooleanFileVisitorHook1 = proc (filterStringBasicArrayList: BasicArrayList): BooleanFileVisitor = newIncludeFileExtensionsBooleanFileVisitor(filterStringBasicArrayList)


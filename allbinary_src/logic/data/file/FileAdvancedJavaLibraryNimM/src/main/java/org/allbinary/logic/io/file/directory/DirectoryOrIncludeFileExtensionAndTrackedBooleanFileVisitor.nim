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
import java/lang/System as SystemModule
export SystemModule
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/java/runtime/process/git/GitProcessHelper as GitProcessHelperModule
export GitProcessHelperModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/file/visitor/IncludeFileExtensionsBooleanFileVisitor as IncludeFileExtensionsBooleanFileVisitorModule
export IncludeFileExtensionsBooleanFileVisitorModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/io/file/directory/TrackedStrings as TrackedStringsModule
export TrackedStringsModule

type
    DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor* = ref object of IncludeFileExtensionsBooleanFileVisitor
        trackedStrings*: TrackedStrings
        gitProcessHelper*: GitProcessHelper
        includesString*: string

proc newDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor*(filterStringBasicArrayList: BasicArrayList): DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor
proc newDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor*(filterStringBasicArrayList: BasicArrayList, includesString: string): DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor
proc initDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor*(this: DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor, filterStringBasicArrayList: BasicArrayList)
proc initDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor*(this: DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor, filterStringBasicArrayList: BasicArrayList, includesString: string)
method visit*(this: DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor, file: AbFile): bool {.discardable.}
method visit*(this: DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor, file: AbFile, fileNameString: string): bool {.discardable.}
proc main*(t: typedesc[DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor], args: JArray[string])

import org/allbinary/logic/io/file/CommonDataFileStrings as CommonDataFileStringsModule
export CommonDataFileStringsModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


# Java field initializers run after the base initializer
proc initFieldsDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(this: DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor) =
    this.trackedStrings = TrackedStrings.getInstance()
    this.gitProcessHelper = GitProcessHelper.getInstance()
    
    discard

proc initDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor*(this: DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor, filterStringBasicArrayList: BasicArrayList) =
        initIncludeFileExtensionsBooleanFileVisitor(this, filterStringBasicArrayList)
        this.initFieldsDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor()
        this.includesString = nil

proc newDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor*(filterStringBasicArrayList: BasicArrayList): DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor =
    result = jnewNamed(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(), "org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor")
    initDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(result, filterStringBasicArrayList)

proc initDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor*(this: DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor, filterStringBasicArrayList: BasicArrayList, includesString: string) =
        initIncludeFileExtensionsBooleanFileVisitor(this, filterStringBasicArrayList)
        this.initFieldsDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor()
        this.includesString = includesString

proc newDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor*(filterStringBasicArrayList: BasicArrayList, includesString: string): DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor =
    result = jnewNamed(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(), "org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor")
    initDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(result, filterStringBasicArrayList, includesString)

method visit*(this: DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor, file: AbFile): bool {.discardable.} =
        if file.isDirectory():
            return true
        if (jIsNil(this.includesString)) or file.getAbsolutePath().indexOf(this.includesString) >= 0:
            return procCall(IncludeFileExtensionsBooleanFileVisitor(this).visit(file))
        else:
            return false

method visit*(this: DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor, file: AbFile, fileNameString: string): bool {.discardable.} =
        let filePath: string = file.getPath()
        if procCall(IncludeFileExtensionsBooleanFileVisitor(this).visit(file, fileNameString)):
            if (not (jContains(filePath, this.trackedStrings.APPLICATION) or jContains(filePath, this.trackedStrings.APP) or jContains(filePath, this.trackedStrings.HTML_TEMP))):
                if (not (jContains(filePath, this.trackedStrings.TARGET_PATH_WINDOWS) or jContains(filePath, this.trackedStrings.TARGET_PATH_UNIX))):
                    if this.gitProcessHelper.isTracked(file):
                        return true
                    else:
                        discard
                else:
                    discard
            else:
                discard
        return false

proc main*(t: typedesc[DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor], args: JArray[string]) =
        let commonFileStrings: CommonDataFileStrings = CommonDataFileStrings.getInstance()
        let list: BasicArrayList = newBasicArrayListD()
        list.add(commonFileStrings.JAVA)
        let filePath: string = "G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java"
        let jresult: bool = newDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(list).visit(AbFile.createAbFileFromRawPath(filePath))
        echo jstr(jstr(jstr(filePath) & jstr(" is Tracked: ")) & jstr(jresult))

when defined(jStaticCheck):
    proc jStaticCheckDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor() {.used.} =
        DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.main(default(JArray[string]))


when declared(newDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitorHook1):
    newDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitorHook1 = proc (filterStringBasicArrayList: BasicArrayList): IncludeFileExtensionsBooleanFileVisitor = newDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(filterStringBasicArrayList)

when declared(newDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitorHook2):
    newDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitorHook2 = proc (filterStringBasicArrayList: BasicArrayList, includesString: string): IncludeFileExtensionsBooleanFileVisitor = newDirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(filterStringBasicArrayList, includesString)


#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.java.runtime.process.git

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/File as FileModule
export FileModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import java/nio/charset/StandardCharsets as StandardCharsetsModule
export StandardCharsetsModule
import java/util/ArrayList as ArrayListModule
export ArrayListModule
import java/util/List as ListModule
export ListModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/file/directory/TrackedStrings as TrackedStringsModule
export TrackedStringsModule

#Do not use this instead just skip target, build, Application paths.
type
    GitProcessHelper* = ref object of JObject
        trackedStrings*: TrackedStrings

proc newGitProcessHelper*(): GitProcessHelper
proc initGitProcessHelper*(this: GitProcessHelper)
proc getInstance*(t: typedesc[GitProcessHelper]): GitProcessHelper {.discardable.}
method trackedFiles*(this: GitProcessHelper, rootAsString: string, pathspec: string): List {.base, discardable.}
method trackedFiles*(this: GitProcessHelper, rootAsString: string, pathspec: string, suffix: string): List {.base, discardable.}
method isTracked*(this: GitProcessHelper, file: AbFile): bool {.base, discardable.}

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/file/AbFileNativeUtil as AbFileNativeUtilModule
export AbFileNativeUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/java/runtime/process/git/ProcessBuilder as ProcessBuilderModule
export ProcessBuilderModule
import org/allbinary/java/runtime/process/git/Process as ProcessModule
export ProcessModule

var GitProcessHelper_instanceValue: GitProcessHelper
var GitProcessHelper_instanceSet = false
var GitProcessHelper_instanceFailed = false
proc instance*(t: typedesc[GitProcessHelper]): GitProcessHelper =
    if not GitProcessHelper_instanceSet:
        GitProcessHelper_instanceSet = true
        try:
            GitProcessHelper_instanceValue = newGitProcessHelper()
        except JException:
            GitProcessHelper_instanceFailed = true
            raise
    elif GitProcessHelper_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GitProcessHelper")
    GitProcessHelper_instanceValue


# Java field initializers run after the base initializer
proc initFieldsGitProcessHelper(this: GitProcessHelper) =
    this.trackedStrings = TrackedStrings.getInstance()
    discard

proc getInstance*(t: typedesc[GitProcessHelper]): GitProcessHelper {.discardable.} =
        return GitProcessHelper.instance

proc initGitProcessHelper*(this: GitProcessHelper) =
        this.initFieldsGitProcessHelper()
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let THIS_IS_SLOW: string = "This is slow consider path exclusion instead"
        logUtil.putF(THIS_IS_SLOW, this, commonStrings.CONSTRUCTOR)

proc newGitProcessHelper*(): GitProcessHelper =
    result = jnewNamed(GitProcessHelper(), "org.allbinary.java.runtime.process.git.GitProcessHelper")
    initGitProcessHelper(result)

method trackedFiles*(this: GitProcessHelper, rootAsString: string, pathspec: string): List {.base, discardable.} =
        return this.trackedFiles(rootAsString, pathspec, ".java")

method trackedFiles*(this: GitProcessHelper, rootAsString: string, pathspec: string, suffix: string): List {.base, discardable.} =
        let process: Process = newProcessBuilder(this.trackedStrings.GIT_COMMAND, this.trackedStrings.CHANGE_DIRECTORY_OPTION, rootAsString, this.trackedStrings.LIST_FILES_COMMAND, this.trackedStrings.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE, this.trackedStrings.PATHSPEC_SEPARATOR, pathspec).redirectError(ProcessBuilder.Redirect.INHERIT).start()
        let output: JArray[int8] = process.getInputStream().readAllBytes()
        let exitCode: int32 = process.waitFor()
        if exitCode != 0:
            raise newJException("IllegalStateException", newStringMaker().append("git ls-files failed for ").append(rootAsString).append(" with exit code ").appendint(exitCode).toString())
        let files: List = newArrayList()
        var start: int32 = 0
        var relativePath: string = ""
        block:
            var index: int32 = 0
            while index < output.length:
                defer: index = index +% 1
                if int32(output[index]) == 0:
                    relativePath = jFromChars(output, start, index -% start, StandardCharsets.UTF_8)
                    if jEndsWith(relativePath, suffix):
                        files.add(relativePath)
                    start = index +% 1
        return files

method isTracked*(this: GitProcessHelper, file: AbFile): bool {.base, discardable.} =
        try:
            let nativeFile: JFile = AbFileNativeUtil.get(file)
            let parentFile: JFile = nativeFile.getParentFile()
            let process: Process = newProcessBuilder(this.trackedStrings.GIT_COMMAND, this.trackedStrings.CHANGE_DIRECTORY_OPTION, parentFile.getPath(), this.trackedStrings.LIST_FILES_COMMAND, this.trackedStrings.ERROR_UNMATCH_OPTION, this.trackedStrings.PATHSPEC_SEPARATOR, nativeFile.getName()).redirectErrorStream(true).start()
            process.getInputStream().readAllBytes()
            return process.waitFor() == 0
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return false

when defined(jStaticCheck):
    proc jStaticCheckGitProcessHelper() {.used.} =
        discard GitProcessHelper.getInstance()
        discard GitProcessHelper.instance


when defined(jClinits):
    proc jclinitGitProcessHelper*() =
        discard GitProcessHelper.instance



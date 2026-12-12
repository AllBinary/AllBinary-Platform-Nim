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
# package org.allbinary.logic.io.file.directory

{.warning[UnusedImport]: off.}
import allbinary_java

type
    TrackedStrings* = ref object of JObject
        TARGET_PATH_WINDOWS*: string
        TARGET_PATH_UNIX*: string
        HTML_TEMP*: string
        APPLICATION*: string
        APP*: string
        GIT_COMMAND*: string
        CHANGE_DIRECTORY_OPTION*: string
        LIST_FILES_COMMAND*: string
        ERROR_UNMATCH_OPTION*: string
        PATHSPEC_SEPARATOR*: string
        SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE*: string

proc newTrackedStrings*(): TrackedStrings
proc getInstance*(t: typedesc[TrackedStrings]): TrackedStrings {.discardable.}


var TrackedStrings_instanceValue: TrackedStrings
var TrackedStrings_instanceSet = false
var TrackedStrings_instanceFailed = false
proc instance*(t: typedesc[TrackedStrings]): TrackedStrings =
    if not TrackedStrings_instanceSet:
        TrackedStrings_instanceSet = true
        try:
            TrackedStrings_instanceValue = newTrackedStrings()
        except JException:
            TrackedStrings_instanceFailed = true
            raise
    elif TrackedStrings_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TrackedStrings")
    TrackedStrings_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTrackedStrings(this: TrackedStrings) =
    this.TARGET_PATH_WINDOWS = "\\target\\"
    this.TARGET_PATH_UNIX = "/target/"
    this.HTML_TEMP = "HTMLTemp"
    this.APPLICATION = "Application"
    this.APP = "\\app"
    this.GIT_COMMAND = "git"
    this.CHANGE_DIRECTORY_OPTION = "-C"
    this.LIST_FILES_COMMAND = "ls-files"
    this.ERROR_UNMATCH_OPTION = "--error-unmatch"
    this.PATHSPEC_SEPARATOR = "--"
    this.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE = "-z"
    discard

proc initTrackedStrings*(this: TrackedStrings) =
    this.initFieldsTrackedStrings()

proc newTrackedStrings*(): TrackedStrings =
    result = jnewNamed(TrackedStrings(), "org.allbinary.logic.io.file.directory.TrackedStrings")
    initTrackedStrings(result)

proc getInstance*(t: typedesc[TrackedStrings]): TrackedStrings {.discardable.} =
        return TrackedStrings.instance

when defined(jStaticCheck):
    proc jStaticCheckTrackedStrings() {.used.} =
        discard TrackedStrings.getInstance()
        discard TrackedStrings.instance


when defined(jClinits):
    proc jclinitTrackedStrings*() =
        discard TrackedStrings.instance



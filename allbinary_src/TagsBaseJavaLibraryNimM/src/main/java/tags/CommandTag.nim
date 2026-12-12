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
# package tags

{.warning[UnusedImport]: off.}
import allbinary_java
import tags/CustomTagSupport as CustomTagSupportModule
export CustomTagSupportModule
import tags/TagStrings as TagStringsModule
export TagStringsModule

type
    CommandTag* = ref object of CustomTagSupport
        tagStringsOfCommandTag*: TagStrings
        command*: string

proc newCommandTag*(): CommandTag
proc initCommandTag*(this: CommandTag)
method setCommand*(this: CommandTag, command: string)
method getCommand*(this: CommandTag): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsCommandTag(this: CommandTag) =
    this.tagStringsOfCommandTag = TagStrings.getInstance()
    this.command = ""
    discard

proc initCommandTag*(this: CommandTag) =
        initCustomTagSupport(this)
        this.initFieldsCommandTag()
        discard

proc newCommandTag*(): CommandTag =
    result = jnewNamed(CommandTag(), "tags.CommandTag")
    initCommandTag(result)

method setCommand*(this: CommandTag, command: string) =
        this.command = command

method getCommand*(this: CommandTag): string {.discardable.} =
        return this.command

when declared(newCommandTagHook0):
    newCommandTagHook0 = proc (): CustomTagSupport = newCommandTag()


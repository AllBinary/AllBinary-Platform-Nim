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
# package org.allbinary.logic.string.tokens

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashSet as HashSetModule
export HashSetModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    UniqueTokens* = ref object of JObject
        specialCharacters*: BasicArrayList

proc newUniqueTokens*(): UniqueTokens
proc initUniqueTokens*(this: UniqueTokens)
method getWhithoutDashesAndSkipNumberOnlyTokens*(this: UniqueTokens, stringVector: BasicArrayList): HashSet {.base, discardable.}
method numberOnly*(this: UniqueTokens, subCleaningString: string): bool {.base, discardable.}
method isSpecialCharacter*(this: UniqueTokens, subCleaningString: string): bool {.base, discardable.}

import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/regex/replace/Replace as ReplaceModule
export ReplaceModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/string/tokens/Tokenizer as TokenizerModule
export TokenizerModule


# Java field initializers run after the base initializer
proc initFieldsUniqueTokens(this: UniqueTokens) =
    this.specialCharacters = newBasicArrayListD()
    discard

proc initUniqueTokens*(this: UniqueTokens) =
        this.initFieldsUniqueTokens()
        this.specialCharacters.add("!")
        this.specialCharacters.add("@")
        this.specialCharacters.add(CommonPhoneStrings.getInstance().POUND)
        this.specialCharacters.add("$")
        this.specialCharacters.add("%")
        this.specialCharacters.add("^")
        this.specialCharacters.add(CommonSeps.getInstance().AMPERSAND)
        this.specialCharacters.add(CommonPhoneStrings.getInstance().STAR)
        this.specialCharacters.add("(")
        this.specialCharacters.add(")")
        this.specialCharacters.add("-")
        this.specialCharacters.add("_")
        this.specialCharacters.add("+")
        this.specialCharacters.add("=")
        this.specialCharacters.add("\\")
        this.specialCharacters.add("|")
        this.specialCharacters.add(AbPathData.getInstance().EXTENSION_SEP)
        this.specialCharacters.add(",")
        this.specialCharacters.add("<")
        this.specialCharacters.add(">")
        this.specialCharacters.add("?")
        this.specialCharacters.add("/")
        this.specialCharacters.add("~")
        this.specialCharacters.add("`")

proc newUniqueTokens*(): UniqueTokens =
    result = jnewNamed(UniqueTokens(), "org.allbinary.logic.string.tokens.UniqueTokens")
    initUniqueTokens(result)

method getWhithoutDashesAndSkipNumberOnlyTokens*(this: UniqueTokens, stringVector: BasicArrayList): HashSet {.base, discardable.} =
        try:
            var hashSet: HashSet = newHashSet()
            var index: int32 = 0
            var commonSeps: CommonSeps = CommonSeps.getInstance()
            while index < stringVector.size():
                var keywords: string = jCastString(stringVector.get(index))
                var tokenizer: Tokenizer = newTokenizer(commonSeps.COMMA)
                var keywordVector: BasicArrayList = tokenizer.getTokensFromString(keywords, newBasicArrayListD())
                block:
                    var forIndex: int32 = 0
                    while forIndex < keywordVector.size():
                        defer: forIndex = forIndex +% 1
                        var cleanString: string = jCastString(keywordVector.get(forIndex))
                        cleanString = jTrim(cleanString)
                        if jIndexOf(cleanString, uint16(ord('-'))) != -1:
                            cleanString = newReplace("-", commonSeps.SPACE).all(cleanString)
                        hashSet.add(cleanString)
                        if jIndexOf(cleanString, uint16(ord(' '))) != -1:
                            var spaceTokenizer: Tokenizer = newTokenizer(commonSeps.SPACE)
                            var subKeywordVector: BasicArrayList = spaceTokenizer.getTokensFromString(cleanString, newBasicArrayListD())
                            block:
                                var spaceIndex: int32 = 0
                                while spaceIndex < subKeywordVector.size():
                                    defer: spaceIndex = spaceIndex +% 1
                                    var subCleanString: string = jCastString(subKeywordVector.get(spaceIndex))
                                    if (not this.isSpecialCharacter(subCleanString)) and (not this.numberOnly(subCleanString)):
                                        hashSet.add(subCleanString)
                index = index +% 1
            return hashSet
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

method numberOnly*(this: UniqueTokens, subCleaningString: string): bool {.base, discardable.} =
        try:
            jParseInt(subCleaningString)
            return true
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "NumberFormatException"):
                let e = jexception
                return false
            else:
                raise jcaught

method isSpecialCharacter*(this: UniqueTokens, subCleaningString: string): bool {.base, discardable.} =
        block:
            var index: int32 = 0
            while index < this.specialCharacters.size():
                defer: index = index +% 1
                if jCompareTo(subCleaningString, jCastString(this.specialCharacters.get(index))) == 0:
                    return true
        return false


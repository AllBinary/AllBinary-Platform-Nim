#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom

{.warning[UnusedImport]: off.}
import allbinary_java

type
    URIResolverStrings* = ref object of JObject
        IMPORT_URL*: string
        ATTEMPT*: string
        BASE*: string
        NEW_PATH*: string
        NOTE*: string
        URL_GLOBAL*: string
        REQUIRED_EXTENSION*: string
        RESOLVE*: string

proc newURIResolverStrings*(): URIResolverStrings
proc getInstance*(t: typedesc[URIResolverStrings]): URIResolverStrings {.discardable.}


var URIResolverStrings_instanceValue: URIResolverStrings
var URIResolverStrings_instanceSet = false
var URIResolverStrings_instanceFailed = false
proc instance*(t: typedesc[URIResolverStrings]): URIResolverStrings =
    if not URIResolverStrings_instanceSet:
        URIResolverStrings_instanceSet = true
        try:
            URIResolverStrings_instanceValue = newURIResolverStrings()
        except JException:
            URIResolverStrings_instanceFailed = true
            raise
    elif URIResolverStrings_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class URIResolverStrings")
    URIResolverStrings_instanceValue


# Java field initializers run after the base initializer
proc initFieldsURIResolverStrings(this: URIResolverStrings) =
    this.IMPORT_URL = "/{import url}"
    this.ATTEMPT = "attempt to use xsl:import: href="
    this.BASE = "\nBase= "
    this.NEW_PATH = "\nNew path= "
    this.NOTE = "\nNote: "
    this.URL_GLOBAL = " is a urlglobal"
    this.REQUIRED_EXTENSION = "\nRequired Extension: "
    this.RESOLVE = "resolve"
    discard

proc initURIResolverStrings*(this: URIResolverStrings) =
    this.initFieldsURIResolverStrings()

proc newURIResolverStrings*(): URIResolverStrings =
    result = jnewNamed(URIResolverStrings(), "org.allbinary.data.tree.dom.URIResolverStrings")
    initURIResolverStrings(result)

proc getInstance*(t: typedesc[URIResolverStrings]): URIResolverStrings {.discardable.} =
        return URIResolverStrings.instance

when defined(jStaticCheck):
    proc jStaticCheckURIResolverStrings() {.used.} =
        discard URIResolverStrings.getInstance()
        discard URIResolverStrings.instance


when defined(jClinits):
    proc jclinitURIResolverStrings*() =
        discard URIResolverStrings.instance



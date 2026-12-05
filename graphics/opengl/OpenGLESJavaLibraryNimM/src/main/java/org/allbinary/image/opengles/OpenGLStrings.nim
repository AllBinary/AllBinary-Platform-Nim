# Generated Code Do Not Modify
# package org.allbinary.image.opengles

{.warning[UnusedImport]: off.}
import allbinary_java

type
    OpenGLStrings* = ref object of JObject
        GL_ERROR_LABEL*: string
        SET*: string

proc newOpenGLStrings*(): OpenGLStrings
proc getInstance*(t: typedesc[OpenGLStrings]): OpenGLStrings {.discardable.}


var OpenGLStrings_instanceValue: OpenGLStrings
var OpenGLStrings_instanceSet = false
proc instance*(t: typedesc[OpenGLStrings]): OpenGLStrings =
    if not OpenGLStrings_instanceSet:
        OpenGLStrings_instanceSet = true
        OpenGLStrings_instanceValue = newOpenGLStrings()
    OpenGLStrings_instanceValue


# Java field initializers run after the base initializer
proc initFieldsOpenGLStrings(this: OpenGLStrings) =
    this.GL_ERROR_LABEL = "GLError: "
    this.SET = "set(GL10)"
    discard

proc initOpenGLStrings*(this: OpenGLStrings) =
    this.initFieldsOpenGLStrings()

proc newOpenGLStrings*(): OpenGLStrings =
    result = OpenGLStrings()
    initOpenGLStrings(result)

proc getInstance*(t: typedesc[OpenGLStrings]): OpenGLStrings {.discardable.} =
        return OpenGLStrings.instance

when defined(jStaticCheck):
    proc jStaticCheckOpenGLStrings() {.used.} =
        discard OpenGLStrings.getInstance()
        discard OpenGLStrings.instance



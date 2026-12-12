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
var OpenGLStrings_instanceFailed = false
proc instance*(t: typedesc[OpenGLStrings]): OpenGLStrings =
    if not OpenGLStrings_instanceSet:
        OpenGLStrings_instanceSet = true
        try:
            OpenGLStrings_instanceValue = newOpenGLStrings()
        except JException:
            OpenGLStrings_instanceFailed = true
            raise
    elif OpenGLStrings_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLStrings")
    OpenGLStrings_instanceValue


# Java field initializers run after the base initializer
proc initFieldsOpenGLStrings(this: OpenGLStrings) =
    this.GL_ERROR_LABEL = "GLError: "
    this.SET = "set(GL10)"
    discard

proc initOpenGLStrings*(this: OpenGLStrings) =
    this.initFieldsOpenGLStrings()

proc newOpenGLStrings*(): OpenGLStrings =
    result = jnewNamed(OpenGLStrings(), "org.allbinary.image.opengles.OpenGLStrings")
    initOpenGLStrings(result)

proc getInstance*(t: typedesc[OpenGLStrings]): OpenGLStrings {.discardable.} =
        return OpenGLStrings.instance

when defined(jStaticCheck):
    proc jStaticCheckOpenGLStrings() {.used.} =
        discard OpenGLStrings.getInstance()
        discard OpenGLStrings.instance


when defined(jClinits):
    proc jclinitOpenGLStrings*() =
        discard OpenGLStrings.instance



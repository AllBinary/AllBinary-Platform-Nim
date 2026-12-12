# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

{.warning[UnusedImport]: off.}
import allbinary_java

type
    SqlTypeStrings* = ref object of JObject
        CHAR_COLUMN*: string
        INT_COLUMN*: string
        MAX_SIZE*: string
        SIXTY_SIZE*: string
        NOT_NULL*: string
        ONE_SIZE*: string
        TWO_SIZE*: string
        THREE_SIZE*: string
        SIX_SIZE*: string
        ELEVEN_SIZE*: string
        TWELVE_SIZE*: string
        ONE_KB_CHAR_COLUMN*: string
        MAX_CHAR_COLUMN*: string
        MAX_CHAR_COLUMN_NOT_NULL*: string
        SIXTY_CHAR_COLUMN_NOT_NULL*: string
        ONE_CHAR_COLUMN_NOT_NULL*: string
        SIX_CHAR_COLUMN_NOT_NULL*: string
        TWELVE_CHAR_COLUMN_NOT_NULL*: string
        TWO_INT_NOT_NULL*: string
        THREE_INT_NOT_NULL*: string
        FOUR_INT_NOT_NULL*: string
        MAX_INT_NOT_NULL*: string
        MAX_INT_UNSIGNED*: string
        MAX_INT_UNSIGNED_NOT_NULL*: string
        MAX_BIG_INT_NOT_NULL*: string
        MAX_BIG_INT_UNSIGNED*: string
        MAX_BIG_INT_UNSIGNED_NOT_NULL*: string
        MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL*: string
        LONG_BLOB*: string
        BLOB*: string
        BLOB_NOT_NULL*: string

proc newSqlTypeStrings*(): SqlTypeStrings
proc getInstance*(t: typedesc[SqlTypeStrings]): SqlTypeStrings {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule

var SqlTypeStrings_instanceValue: SqlTypeStrings
var SqlTypeStrings_instanceSet = false
var SqlTypeStrings_instanceFailed = false
proc instance*(t: typedesc[SqlTypeStrings]): SqlTypeStrings =
    if not SqlTypeStrings_instanceSet:
        SqlTypeStrings_instanceSet = true
        try:
            SqlTypeStrings_instanceValue = newSqlTypeStrings()
        except JException:
            SqlTypeStrings_instanceFailed = true
            raise
    elif SqlTypeStrings_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SqlTypeStrings")
    SqlTypeStrings_instanceValue


# Java field initializers run after the base initializer
proc initFieldsSqlTypeStrings(this: SqlTypeStrings) =
    this.CHAR_COLUMN = "VARCHAR"
    this.INT_COLUMN = "VARCHAR"
    this.MAX_SIZE = "(255)"
    this.SIXTY_SIZE = "(60)"
    this.NOT_NULL = "NOT NULL"
    this.ONE_SIZE = "(1)"
    this.TWO_SIZE = "(2)"
    this.THREE_SIZE = "(3)"
    this.SIX_SIZE = "(6)"
    this.ELEVEN_SIZE = "(11)"
    this.TWELVE_SIZE = "(12)"
    this.ONE_KB_CHAR_COLUMN = newStringMaker().append(CommonSeps.getInstance().SPACE).append(this.CHAR_COLUMN).append("(1024)").append(CommonSeps.getInstance().COMMA_SEP).toString()
    this.MAX_CHAR_COLUMN = newStringMaker().append(CommonSeps.getInstance().SPACE).append(this.CHAR_COLUMN).append(this.MAX_SIZE).append(CommonSeps.getInstance().COMMA_SEP).toString()
    this.MAX_CHAR_COLUMN_NOT_NULL = newStringMaker().append(CommonSeps.getInstance().SPACE).append(this.CHAR_COLUMN).append(this.MAX_SIZE).append(CommonSeps.getInstance().SPACE).append(this.NOT_NULL).append(CommonSeps.getInstance().COMMA_SEP).toString()
    this.SIXTY_CHAR_COLUMN_NOT_NULL = newStringMaker().append(CommonSeps.getInstance().SPACE).append(this.CHAR_COLUMN).append(this.SIXTY_SIZE).append(this.NOT_NULL).append(CommonSeps.getInstance().COMMA_SEP).toString()
    this.ONE_CHAR_COLUMN_NOT_NULL = newStringMaker().append(CommonSeps.getInstance().SPACE).append(this.CHAR_COLUMN).append(this.ONE_SIZE).append(this.NOT_NULL).append(CommonSeps.getInstance().COMMA_SEP).toString()
    this.SIX_CHAR_COLUMN_NOT_NULL = newStringMaker().append(CommonSeps.getInstance().SPACE).append(this.CHAR_COLUMN).append(this.SIX_SIZE).append(this.NOT_NULL).append(CommonSeps.getInstance().COMMA_SEP).toString()
    this.TWELVE_CHAR_COLUMN_NOT_NULL = newStringMaker().append(CommonSeps.getInstance().SPACE).append(this.CHAR_COLUMN).append(this.TWELVE_SIZE).append(this.NOT_NULL).append(CommonSeps.getInstance().COMMA_SEP).toString()
    this.TWO_INT_NOT_NULL = " INT(2) NOT NULL, "
    this.THREE_INT_NOT_NULL = " INT(3) NOT NULL, "
    this.FOUR_INT_NOT_NULL = " INT(4) NOT NULL, "
    this.MAX_INT_NOT_NULL = " INT(11) NOT NULL, "
    this.MAX_INT_UNSIGNED = " INT(11) UNSIGNED, "
    this.MAX_INT_UNSIGNED_NOT_NULL = " INT(11) UNSIGNED NOT NULL, "
    this.MAX_BIG_INT_NOT_NULL = " BIGINT(19) NOT NULL, "
    this.MAX_BIG_INT_UNSIGNED = " BIGINT(19) UNSIGNED, "
    this.MAX_BIG_INT_UNSIGNED_NOT_NULL = " BIGINT(19) UNSIGNED NOT NULL, "
    this.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL = " BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,"
    this.LONG_BLOB = " LONGBLOB, "
    this.BLOB = " BLOB, "
    this.BLOB_NOT_NULL = " BLOB NOT NULL, "
    discard

proc initSqlTypeStrings*(this: SqlTypeStrings) =
    this.initFieldsSqlTypeStrings()

proc newSqlTypeStrings*(): SqlTypeStrings =
    result = jnewNamed(SqlTypeStrings(), "org.allbinary.logic.communication.sql.SqlTypeStrings")
    initSqlTypeStrings(result)

proc getInstance*(t: typedesc[SqlTypeStrings]): SqlTypeStrings {.discardable.} =
        return SqlTypeStrings.instance

when defined(jStaticCheck):
    proc jStaticCheckSqlTypeStrings() {.used.} =
        discard SqlTypeStrings.getInstance()
        discard SqlTypeStrings.instance


when defined(jClinits):
    proc jclinitSqlTypeStrings*() =
        discard SqlTypeStrings.instance



* SYNTAX TEST "source.cics-csd" "DFHCSDUP input"
*--- comment record ---*
*<---------------------- comment.line.asterisk.cics-csd
DEFINE PROGRAM(COTRTLIC) GROUP(CARDDEMO)
*<------ keyword.control.command.cics-csd
*      ^^^^^^^ storage.type.resource.cics-csd
*             ^ punctuation.section.parens.begin.cics-csd
*              ^^^^^^^^ entity.name.resource.cics-csd
*                      ^ punctuation.section.parens.end.cics-csd
*                        ^^^^^ entity.other.attribute-name.cics-csd
*                              ^^^^^^^^ string.unquoted.value.cics-csd
       LANGUAGE(COBOL) RELOAD(YES) RESIDENT(NO) TWASIZE(0)
*      ^^^^^^^^ entity.other.attribute-name.cics-csd
*               ^^^^^ string.unquoted.value.cics-csd
*                      ^^^^^^ entity.other.attribute-name.cics-csd
*                             ^^^ constant.language.boolean.cics-csd
*                                           ^^ constant.language.boolean.cics-csd
*                                                       ^ constant.numeric.integer.cics-csd
       WAITTIME(0,0,0) DEFINETIME(23/03/06 23:47:41) DSNAME01(AWS.M2.LOADLIB)
*               ^ constant.numeric.integer.cics-csd
*                ^ punctuation.separator.comma.cics-csd
*                                 ^^^^^^^^ - constant.numeric.integer.cics-csd
*                                                             ^^^^^^^^^^^^^^ - constant
 DEFINE TRANSACTION(CTLI) GROUP(CARDDEMO)
*^^^^^^ keyword.control.command.cics-csd
*       ^^^^^^^^^^^ storage.type.resource.cics-csd
*                   ^^^^ entity.name.resource.cics-csd
 DESCRIPTION(CREDIT CARD TRAN TYPE INQ MAP)
*^^^^^^^^^^^ entity.other.attribute-name.cics-csd
*            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.unquoted.description.cics-csd
*                                         ^ punctuation.section.parens.end.cics-csd
       DESCRIPTION(Call the patchRedbook (RFC6902) operation) PROGRAM(X)
*                                                  ^^^^^^^^^ string.unquoted.description.cics-csd
*                                                           ^ punctuation.section.parens.end.cics-csd
*                                                             ^^^^^^^ entity.other.attribute-name.cics-csd
       DESCRIPTION('It''s the BANK menu') STATUS(ENABLED)
*                  ^ punctuation.definition.string.begin.cics-csd
*                  ^^^^^^^^^^^^^^^^^^^^^ string.quoted.single.cics-csd
*                     ^^ constant.character.escape.cics-csd
*                                      ^ punctuation.definition.string.end.cics-csd
*                                       ^ punctuation.section.parens.end.cics-csd
*                                         ^^^^^^ entity.other.attribute-name.cics-csd
* continuation: an * in column 72 carries the value onto the next record
       DESCRIPTION(A description that is long enough to need a second  *
continuation record) RESIDENT(NO)
*<------------------ string.unquoted.description.cics-csd
*                  ^ punctuation.section.parens.end.cics-csd
*                    ^^^^^^^^ entity.other.attribute-name.cics-csd
*                             ^^ constant.language.boolean.cics-csd
       DESCRIPTION(unclosed value ends at the end of the record
DEFINE FILE(CUSTOMER) GROUP(BANK) ADD(YES) DELETE(YES)
*<------ keyword.control.command.cics-csd
*      ^^^^ storage.type.resource.cics-csd
*                                 ^^^ entity.other.attribute-name.cics-csd
*                                          ^^^^^^ entity.other.attribute-name.cics-csd
       DELETE(YES) ADD(NO)
*      ^^^^^^ entity.other.attribute-name.cics-csd
*      ^^^^^^ - keyword.control
*                  ^^^ entity.other.attribute-name.cics-csd
DELETE GROUP(ZSMSGRP) ALL
*<------ keyword.control.command.cics-csd
*      ^^^^^ storage.type.resource.cics-csd
*            ^^^^^^^ entity.name.resource.cics-csd
*                     ^^^ keyword.other.option.cics-csd
ADD GROUP(LIFECORE) LIST(LCLIST)
*<--- keyword.control.command.cics-csd
*   ^^^^^ storage.type.resource.cics-csd
*                   ^^^^ entity.other.attribute-name.cics-csd
LIST ALL OBJECTS
*<---- keyword.control.command.cics-csd
*    ^^^ keyword.other.option.cics-csd
*        ^^^^^^^ keyword.other.option.cics-csd
SCAN ALL PROGRAM(DFHMIRS)
*    ^^^ keyword.other.option.cics-csd
*        ^^^^^^^ storage.type.resource.cics-csd
*                ^^^^^^^ entity.name.resource.cics-csd
define urimap(zsmsmsg) group(zsmsgrp) host(*) path(/messages) portnumber(9081)
*<------ keyword.control.command.cics-csd
*      ^^^^^^ storage.type.resource.cics-csd
*                                          ^ string.unquoted.value.cics-csd
*                                          ^ - punctuation.separator.continuation
*                                                                        ^^^^ constant.numeric.integer.cics-csd
DEF DB2TRAN(CTLITRAN) GROUP(CARDDEMO)
*<--- keyword.control.command.cics-csd
*   ^^^^^^^ storage.type.resource.cics-csd
INITIALIZE
*<---------- keyword.control.command.cics-csd
UPGRADE USING(DFHCURDS) REPLACE
*<------- keyword.control.command.cics-csd
*       ^^^^^ entity.other.attribute-name.cics-csd
*                       ^^^^^^^ keyword.other.option.cics-csd
APPEND LIST(LIST1) TO(LIST2)
*<------ keyword.control.command.cics-csd
*      ^^^^ storage.type.resource.cics-csd
*                  ^^ entity.other.attribute-name.cics-csd
COPY GROUP(OLDGRP) TO(NEWGRP) MERGE
*<---- keyword.control.command.cics-csd
*                             ^^^^^ keyword.other.option.cics-csd
SERVICE FROMCSD(DFHCSD) LEVEL(030)
*<------- keyword.control.command.cics-csd
*       ^^^^^^^ entity.other.attribute-name.cics-csd
*                             ^^^ constant.numeric.integer.cics-csd
* a continued record may begin with * (APAR PH20091); it is not a comment
       HOST(www.example.com.a.long.host.name.split.at.column           *
*<-------------------------------------------------------------------- - comment
*                                                                      ^ punctuation.separator.continuation.cics-csd
*.example.com) PORT(80)
*<------------ string.unquoted.value.cics-csd
*<------------ - comment
*            ^ punctuation.section.parens.end.cics-csd
*                   ^^ constant.numeric.integer.cics-csd

; ============================================================================
; Function: sub_4E06
; Address:  0x00004E06 - 0x000054BE (size=1720 bytes, chunks=1)
; Callers (2):
;   <- 0x00004DC0 (sub_4D80) [Code_Near_Call]
;   <- 0x00004E04 (sub_4DC4) [Code_Near_Jump]
; Callees (6):
;   -> 0x000060D4 (sub_60D4) [Code_Near_Call]
;   -> 0x00006098 (sub_6098) [Code_Near_Call]
;   -> 0x00004BFC (sub_4BFC) [Code_Near_Call]
;   -> 0x00004BB4 (sub_4BB4) [Code_Near_Call]
;   -> 0x00004B84 (sub_4B84) [Code_Near_Call]
;   -> 0x00004BDC (sub_4BDC) [Code_Near_Call]
; ============================================================================

sub_4E06:
  ; XREF IN: 0x00004DC0(Code_Near_Call)
  00004E06  6A10E1D67770      bld     #7, @0xFFFFE1D6:16  ; XREF OUT: 0xFFFFE1D6
  00004E0C  6A18E29E6770      bst     #7, @0xFFFFE29E:16  ; XREF OUT: 0xFFFFE29E
  00004E12  6A09E134          mov.b   @0xFFFFE134:16, r1l  ; XREF OUT: 0xFFFFE134
  00004E16  6A89E298          mov.b   r1l, @0xFFFFE298:16  ; XREF OUT: 0xFFFFE298
  00004E1A  6B01E138          mov.w   @0xFFFFE138:16, r1  ; XREF OUT: 0xFFFFE138
  00004E1E  6B81E29C          mov.w   r1, @0xFFFFE29C:16  ; XREF OUT: 0xFFFFE29C
  00004E22  6A09E136          mov.b   @0xFFFFE136:16, r1l  ; XREF OUT: 0xFFFFE136
  00004E26  6A89E29A          mov.b   r1l, @0xFFFFE29A:16  ; XREF OUT: 0xFFFFE29A
  00004E2A  6A09E135          mov.b   @0xFFFFE135:16, r1l  ; XREF OUT: 0xFFFFE135
  00004E2E  6A89E299          mov.b   r1l, @0xFFFFE299:16  ; XREF OUT: 0xFFFFE299
  00004E32  5A00526C          jmp     loc_526C:24  ; XREF OUT: 0x0000526C:loc_526C
loc_4E36:
  ; XREF IN: 0x00004E04(Code_Near_Jump)
  00004E36  01006DF2          push.l  er2
  00004E3A  01206DF4          stm.l   er4-er6, @-sp
  00004E3E  7937000E          sub.w   #0xE, r7
  00004E42  01006B02E28E      mov.l   @0xFFFFE28E:16, er2  ; XREF OUT: 0xFFFFE28E
  00004E48  0FA6              mov.l   er2, er6
  00004E4A  6A0CE292          mov.b   @0xFFFFE292:16, r4l  ; XREF OUT: 0xFFFFE292
  00004E4E  1A80              sub.l   er0, er0
  00004E50  0CC8              mov.b   r4l, r0l
  00004E52  1030              shll.l  er0
  00004E54  78006B20000062A0  mov.w   @(0x62A0:32,er0), r0
  00004E5C  17F0              exts.l  er0
  00004E5E  0F81              mov.l   er0, er1
  00004E60  6A10E29E7360      btst    #6, @0xFFFFE29E:16  ; XREF OUT: 0xFFFFE29E
  00004E66  4708              beq     loc_4E70:8  ; XREF OUT: 0x00004E70:loc_4E70
  00004E68  6B00E294          mov.w   @0xFFFFE294:16, r0  ; XREF OUT: 0xFFFFE294
  00004E6C  17F0              exts.l  er0
  00004E6E  0A82              add.l   er0, er2
loc_4E70:
  ; XREF IN: 0x00004E66(Code_Near_Jump)
  00004E70  0A92              add.l   er1, er2
  00004E72  AC09              cmp.b   #9, r4l
  00004E74  4724              beq     loc_4E9A:8  ; XREF OUT: 0x00004E9A:loc_4E9A
  00004E76  7A12076B8558      add.l   #0x76B8558, er2
  00004E7C  AC04              cmp.b   #4, r4l
  00004E7E  4704              beq     loc_4E84:8  ; XREF OUT: 0x00004E84:loc_4E84
  00004E80  AC05              cmp.b   #5, r4l
  00004E82  4622              bne     loc_4EA6:8  ; XREF OUT: 0x00004EA6:loc_4EA6
loc_4E84:
  ; XREF IN: 0x00004E7E(Code_Near_Jump)
  00004E84  1A80              sub.l   er0, er0
  00004E86  6A08E296          mov.b   @0xFFFFE296:16, r0l  ; XREF OUT: 0xFFFFE296
  00004E8A  1030              shll.l  er0
  00004E8C  78006B200000629A  mov.w   @(0x629A:32,er0), r0
  00004E94  17F0              exts.l  er0
  00004E96  1A82              sub.l   er0, er2
  00004E98  400C              bra     loc_4EA6:8  ; XREF OUT: 0x00004EA6:loc_4EA6
loc_4E9A:
  ; XREF IN: 0x00004E74(Code_Near_Jump)
  00004E9A  7A16009C5388      add.l   #0x9C5388, er6
  00004EA0  7A120807D8E0      add.l   #0x807D8E0, er2
loc_4EA6:
  ; XREF IN: 0x00004E82(Code_Near_Jump), 0x00004E98(Code_Near_Jump)
  00004EA6  1900              sub.w   r0, r0
  00004EA8  69F0              mov.w   r0, @sp
  00004EAA  01006FF20006      mov.l   er2, @(0x1E+var_18:16,sp)
  00004EB0  01006FF20002      mov.l   er2, @(0x1E+var_1C:16,sp)
  00004EB6  01006974          mov.l   @sp, er4
  00004EBA  6F720004          mov.w   @(0x1E+var_1C+2:16,sp), r2
  00004EBE  7A2601C9C380      cmp.l   #0x1C9C380, er6
  00004EC4  5850016C          bcs     loc_5034:16  ; XREF OUT: 0x00005034:loc_5034
  00004EC8  0D20              mov.w   r2, r0
  00004ECA  1770              extu.l  er0
  00004ECC  7A2617D78400      cmp.l   #0x17D78400, er6
  00004ED2  4526              bcs     loc_4EFA:8  ; XREF OUT: 0x00004EFA:loc_4EFA
  00004ED4  1AD5              sub.l   er5, er5
  00004ED6  FD4A              mov.b   #0x4A, r5l ; 'J'
  00004ED8  0FD1              mov.l   er5, er1
  00004EDA  5E0060D4          jsr     sub_60D4:24  ; XREF OUT: 0x000060D4:sub_60D4
  00004EDE  0F82              mov.l   er0, er2
  00004EE0  6FF00004          mov.w   r0, @(0x1E+var_1C+2:16,sp)
  00004EE4  0FC0              mov.l   er4, er0
  00004EE6  0FD1              mov.l   er5, er1
  00004EE8  5E0060D4          jsr     sub_60D4:24  ; XREF OUT: 0x000060D4:sub_60D4
  00004EEC  0DA1              mov.w   e2, r1
  00004EEE  1999              sub.w   e1, e1
  00004EF0  0A90              add.l   er1, er0
  00004EF2  010069F0          mov.l   er0, @sp
  00004EF6  1888              sub.b   r0l, r0l
  00004EF8  4026              bra     loc_4F20:8  ; XREF OUT: 0x00004F20:loc_4F20
loc_4EFA:
  ; XREF IN: 0x00004ED2(Code_Near_Jump)
  00004EFA  1AD5              sub.l   er5, er5
  00004EFC  FD94              mov.b   #0x94, r5l
  00004EFE  0FD1              mov.l   er5, er1
  00004F00  5E0060D4          jsr     sub_60D4:24  ; XREF OUT: 0x000060D4:sub_60D4
  00004F04  0F82              mov.l   er0, er2
  00004F06  6FF00004          mov.w   r0, @(0x1E+var_1C+2:16,sp)
  00004F0A  0FC0              mov.l   er4, er0
  00004F0C  0FD1              mov.l   er5, er1
  00004F0E  5E0060D4          jsr     sub_60D4:24  ; XREF OUT: 0x000060D4:sub_60D4
  00004F12  0F81              mov.l   er0, er1
  00004F14  0DA0              mov.w   e2, r0
  00004F16  1988              sub.w   e0, e0
  00004F18  0A81              add.l   er0, er1
  00004F1A  010069F1          mov.l   er1, @sp
  00004F1E  F801              mov.b   #1, r0l
loc_4F20:
  ; XREF IN: 0x00004EF8(Code_Near_Jump)
  00004F20  6EF8000C          mov.b   r0l, @(0x1E+var_12:16,sp)
  00004F24  6F700004          mov.w   @(0x1E+var_1C+2:16,sp), r0
  00004F28  1770              extu.l  er0
  00004F2A  7A04000010FD      mov.l   #0x10FD, er4
  00004F30  0FC1              mov.l   er4, er1
  00004F32  5E0060D4          jsr     sub_60D4:24  ; XREF OUT: 0x000060D4:sub_60D4
  00004F36  0F82              mov.l   er0, er2
  00004F38  6FF00004          mov.w   r0, @(0x1E+var_1C+2:16,sp)
  00004F3C  01006970          mov.l   @sp, er0
  00004F40  0FC1              mov.l   er4, er1
  00004F42  5E0060D4          jsr     sub_60D4:24  ; XREF OUT: 0x000060D4:sub_60D4
  00004F46  0F81              mov.l   er0, er1
  00004F48  0DA0              mov.w   e2, r0
  00004F4A  1988              sub.w   e0, e0
  00004F4C  0A81              add.l   er0, er1
  00004F4E  010069F1          mov.l   er1, @sp
  00004F52  01006F710002      mov.l   @(0x1E+var_1C:16,sp), er1
  00004F58  0F90              mov.l   er1, er0
  00004F5A  7A1000058B6F      add.l   #0x58B6F, er0
  00004F60  0F82              mov.l   er0, er2
  00004F62  1F90              cmp.l   er1, er0
  00004F64  4406              bcc     loc_4F6C:8  ; XREF OUT: 0x00004F6C:loc_4F6C
  00004F66  6970              mov.w   @sp, r0
  00004F68  0B50              inc.w   #1, r0
  00004F6A  69F0              mov.w   r0, @sp
loc_4F6C:
  ; XREF IN: 0x00004F64(Code_Near_Jump)
  00004F6C  01006FF20002      mov.l   er2, @(0x1E+var_1C:16,sp)
  00004F72  01006974          mov.l   @sp, er4
  00004F76  0FC0              mov.l   er4, er0
  00004F78  7A050000956A      mov.l   #0x956A, er5
  00004F7E  0FD1              mov.l   er5, er1
  00004F80  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  00004F84  010069F0          mov.l   er0, @sp
  00004F88  6F720004          mov.w   @(0x1E+var_1C+2:16,sp), r2
  00004F8C  1772              extu.l  er2
  00004F8E  0FC0              mov.l   er4, er0
  00004F90  0FD1              mov.l   er5, er1
  00004F92  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  00004F96  0F90              mov.l   er1, er0
  00004F98  0D08              mov.w   r0, e0
  00004F9A  1900              sub.w   r0, r0
  00004F9C  0A82              add.l   er0, er2
  00004F9E  0FA0              mov.l   er2, er0
  00004FA0  0FD1              mov.l   er5, er1
  00004FA2  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  00004FA6  6FF00004          mov.w   r0, @(0x1E+var_1C+2:16,sp)
  00004FAA  01006974          mov.l   @sp, er4
  00004FAE  0FC0              mov.l   er4, er0
  00004FB0  79050013          mov.w   #0x13, r5
  00004FB4  0FD1              mov.l   er5, er1
  00004FB6  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  00004FBA  010069F0          mov.l   er0, @sp
  00004FBE  6F720004          mov.w   @(0x1E+var_1C+2:16,sp), r2
  00004FC2  1772              extu.l  er2
  00004FC4  0FD1              mov.l   er5, er1
  00004FC6  0FC0              mov.l   er4, er0
  00004FC8  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  00004FCC  0F90              mov.l   er1, er0
  00004FCE  0D08              mov.w   r0, e0
  00004FD0  1900              sub.w   r0, r0
  00004FD2  0AA0              add.l   er2, er0
  00004FD4  0FD1              mov.l   er5, er1
  00004FD6  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  00004FDA  6FF00004          mov.w   r0, @(0x1E+var_1C+2:16,sp)
  00004FDE  6E79000C          mov.b   @(0x1E+var_12:16,sp), r1l
  00004FE2  01006F700006      mov.l   @(0x1E+var_18:16,sp), er0
  00004FE8  A920              cmp.b   #0x20, r1l ; ' '
  00004FEA  4B04              bmi     loc_4FF0:8  ; XREF OUT: 0x00004FF0:loc_4FF0
  00004FEC  1A80              sub.l   er0, er0
  00004FEE  4028              bra     loc_5018:8  ; XREF OUT: 0x00005018:loc_5018
loc_4FF0:
  ; XREF IN: 0x00004FEA(Code_Near_Jump)
  00004FF0  7349              btst    #4, r1l
  00004FF2  4704              beq     loc_4FF8:8  ; XREF OUT: 0x00004FF8:loc_4FF8
  00004FF4  0D08              mov.w   r0, e0
  00004FF6  1900              sub.w   r0, r0
loc_4FF8:
  ; XREF IN: 0x00004FF2(Code_Near_Jump)
  00004FF8  7339              btst    #3, r1l
  00004FFA  4708              beq     loc_5004:8  ; XREF OUT: 0x00005004:loc_5004
  00004FFC  1070              shll.l  #2, er0
  00004FFE  1070              shll.l  #2, er0
  00005000  1070              shll.l  #2, er0
  00005002  1070              shll.l  #2, er0
loc_5004:
  ; XREF IN: 0x00004FFA(Code_Near_Jump)
  00005004  7329              btst    #2, r1l
  00005006  4704              beq     loc_500C:8  ; XREF OUT: 0x0000500C:loc_500C
  00005008  1070              shll.l  #2, er0
  0000500A  1070              shll.l  #2, er0
loc_500C:
  ; XREF IN: 0x00005006(Code_Near_Jump)
  0000500C  7319              btst    #1, r1l
  0000500E  4702              beq     loc_5012:8  ; XREF OUT: 0x00005012:loc_5012
  00005010  1070              shll.l  #2, er0
loc_5012:
  ; XREF IN: 0x0000500E(Code_Near_Jump)
  00005012  7309              btst    #0, r1l
  00005014  4702              beq     loc_5018:8  ; XREF OUT: 0x00005018:loc_5018
  00005016  1030              shll.l  er0
loc_5018:
  ; XREF IN: 0x00004FEE(Code_Near_Jump), 0x00005014(Code_Near_Jump)
  00005018  01006F740002      mov.l   @(0x1E+var_1C:16,sp), er4
  0000501E  0AC0              add.l   er4, er0
  00005020  01006B80E286      mov.l   er0, @0xFFFFE286:16  ; XREF OUT: 0xFFFFE286
  00005026  7A2600D418E0      cmp.l   #0xD418E0, er6
  0000502C  58500120          bcs     loc_5150:16  ; XREF OUT: 0x00005150:loc_5150
  00005030  5A00514A          jmp     loc_514A:24  ; XREF OUT: 0x0000514A:loc_514A
loc_5034:
  ; XREF IN: 0x00004EC4(Code_Near_Jump)
  00005034  0D20              mov.w   r2, r0
  00005036  1770              extu.l  er0
  00005038  7A0500000128      mov.l   #0x128, er5
  0000503E  0FD1              mov.l   er5, er1
  00005040  5E0060D4          jsr     sub_60D4:24  ; XREF OUT: 0x000060D4:sub_60D4
  00005044  0F82              mov.l   er0, er2
  00005046  6FF00004          mov.w   r0, @(0x1E+var_1C+2:16,sp)
  0000504A  0FC0              mov.l   er4, er0
  0000504C  0FD1              mov.l   er5, er1
  0000504E  5E0060D4          jsr     sub_60D4:24  ; XREF OUT: 0x000060D4:sub_60D4
  00005052  0DA1              mov.w   e2, r1
  00005054  1999              sub.w   e1, e1
  00005056  0A90              add.l   er1, er0
  00005058  010069F0          mov.l   er0, @sp
  0000505C  6F700004          mov.w   @(0x1E+var_1C+2:16,sp), r0
  00005060  1770              extu.l  er0
  00005062  7A04000010FD      mov.l   #0x10FD, er4
  00005068  0FC1              mov.l   er4, er1
  0000506A  5E0060D4          jsr     sub_60D4:24  ; XREF OUT: 0x000060D4:sub_60D4
  0000506E  0F82              mov.l   er0, er2
  00005070  6FF00004          mov.w   r0, @(0x1E+var_1C+2:16,sp)
  00005074  01006970          mov.l   @sp, er0
  00005078  0FC1              mov.l   er4, er1
  0000507A  5E0060D4          jsr     sub_60D4:24  ; XREF OUT: 0x000060D4:sub_60D4
  0000507E  0F81              mov.l   er0, er1
  00005080  0DA0              mov.w   e2, r0
  00005082  1988              sub.w   e0, e0
  00005084  0A81              add.l   er0, er1
  00005086  010069F1          mov.l   er1, @sp
  0000508A  01006F710002      mov.l   @(0x1E+var_1C:16,sp), er1
  00005090  0F90              mov.l   er1, er0
  00005092  7A1000058B6F      add.l   #0x58B6F, er0
  00005098  0F82              mov.l   er0, er2
  0000509A  1F90              cmp.l   er1, er0
  0000509C  4406              bcc     loc_50A4:8  ; XREF OUT: 0x000050A4:loc_50A4
  0000509E  6970              mov.w   @sp, r0
  000050A0  0B50              inc.w   #1, r0
  000050A2  69F0              mov.w   r0, @sp
loc_50A4:
  ; XREF IN: 0x0000509C(Code_Near_Jump)
  000050A4  01006FF20002      mov.l   er2, @(0x1E+var_1C:16,sp)
  000050AA  01006974          mov.l   @sp, er4
  000050AE  0FC0              mov.l   er4, er0
  000050B0  7905956A          mov.w   #0x956A, r5
  000050B4  0FD1              mov.l   er5, er1
  000050B6  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  000050BA  010069F0          mov.l   er0, @sp
  000050BE  6F720004          mov.w   @(0x1E+var_1C+2:16,sp), r2
  000050C2  1772              extu.l  er2
  000050C4  0FD1              mov.l   er5, er1
  000050C6  0FC0              mov.l   er4, er0
  000050C8  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  000050CC  0F90              mov.l   er1, er0
  000050CE  0D08              mov.w   r0, e0
  000050D0  1900              sub.w   r0, r0
  000050D2  0A82              add.l   er0, er2
  000050D4  0FA0              mov.l   er2, er0
  000050D6  0FD1              mov.l   er5, er1
  000050D8  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  000050DC  6FF00004          mov.w   r0, @(0x1E+var_1C+2:16,sp)
  000050E0  01006974          mov.l   @sp, er4
  000050E4  0FC0              mov.l   er4, er0
  000050E6  79050013          mov.w   #0x13, r5
  000050EA  0FD1              mov.l   er5, er1
  000050EC  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  000050F0  010069F0          mov.l   er0, @sp
  000050F4  6F720004          mov.w   @(0x1E+var_1C+2:16,sp), r2
  000050F8  1772              extu.l  er2
  000050FA  0FD1              mov.l   er5, er1
  000050FC  0FC0              mov.l   er4, er0
  000050FE  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  00005102  0F90              mov.l   er1, er0
  00005104  0D08              mov.w   r0, e0
  00005106  1900              sub.w   r0, r0
  00005108  0AA0              add.l   er2, er0
  0000510A  0FD1              mov.l   er5, er1
  0000510C  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  00005110  6FF00004          mov.w   r0, @(0x1E+var_1C+2:16,sp)
  00005114  01006F740006      mov.l   @(0x1E+var_18:16,sp), er4
  0000511A  1074              shll.l  #2, er4
  0000511C  01006FF40006      mov.l   er4, @(0x1E+var_18:16,sp)
  00005122  01006F720002      mov.l   @(0x1E+var_1C:16,sp), er2
  00005128  0AA4              add.l   er2, er4
  0000512A  01006FF40006      mov.l   er4, @(0x1E+var_18:16,sp)
  00005130  01006B84E286      mov.l   er4, @0xFFFFE286:16  ; XREF OUT: 0xFFFFE286
  00005136  7A2600D418E0      cmp.l   #0xD418E0, er6
  0000513C  4512              bcs     loc_5150:8  ; XREF OUT: 0x00005150:loc_5150
  0000513E  79001600          mov.w   #0x1600, r0
  00005142  7A2600E4E1C0      cmp.l   #0xE4E1C0, er6
  00005148  440A              bcc     loc_5154:8  ; XREF OUT: 0x00005154:loc_5154
loc_514A:
  ; XREF IN: 0x00005030(Code_Near_Jump)
  0000514A  79003C00          mov.w   #0x3C00, r0
  0000514E  4004              bra     loc_5154:8  ; XREF OUT: 0x00005154:loc_5154
loc_5150:
  ; XREF IN: 0x0000502C(Code_Near_Jump), 0x0000513C(Code_Near_Jump)
  00005150  79002900          mov.w   #0x2900, r0
loc_5154:
  ; XREF IN: 0x00005148(Code_Near_Jump), 0x0000514E(Code_Near_Jump)
  00005154  6B80E28A          mov.w   r0, @0xFFFFE28A:16  ; XREF OUT: 0xFFFFE28A
  00005158  5E004BFC          jsr     sub_4BFC:24  ; XREF OUT: 0x00004BFC:sub_4BFC
  0000515C  6B00E28C          mov.w   @0xFFFFE28C:16, r0  ; XREF OUT: 0xFFFFE28C
  00005160  6B08E28A          mov.w   @0xFFFFE28A:16, e0  ; XREF OUT: 0xFFFFE28A
  00005164  1D80              cmp.w   e0, r0
  00005166  4612              bne     loc_517A:8  ; XREF OUT: 0x0000517A:loc_517A
  00005168  01006B00E286      mov.l   @0xFFFFE286:16, er0  ; XREF OUT: 0xFFFFE286
  0000516E  01006B01E2A0      mov.l   @0xFFFFE2A0:16, er1  ; XREF OUT: 0xFFFFE2A0
  00005174  1F81              cmp.l   er0, er1
  00005176  4746              beq     loc_51BE:8  ; XREF OUT: 0x000051BE:loc_51BE
  00005178  4026              bra     loc_51A0:8  ; XREF OUT: 0x000051A0:loc_51A0
loc_517A:
  ; XREF IN: 0x00005166(Code_Near_Jump)
  0000517A  7FE27230          bclr    #3, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  0000517E  7A0000FFE28A      mov.l   #unk_FFE28A, er0  ; XREF OUT: 0x00FFE28A:unk_FFE28A
  00005184  5E004BB4          jsr     sub_4BB4:24  ; XREF OUT: 0x00004BB4:sub_4BB4
  00005188  6B01E28A          mov.w   @0xFFFFE28A:16, r1  ; XREF OUT: 0xFFFFE28A
  0000518C  6B81E28C          mov.w   r1, @0xFFFFE28C:16  ; XREF OUT: 0xFFFFE28C
  00005190  01006B00E286      mov.l   @0xFFFFE286:16, er0  ; XREF OUT: 0xFFFFE286
  00005196  01006B01E2A0      mov.l   @0xFFFFE2A0:16, er1  ; XREF OUT: 0xFFFFE2A0
  0000519C  1F81              cmp.l   er0, er1
  0000519E  471A              beq     loc_51BA:8  ; XREF OUT: 0x000051BA:loc_51BA
loc_51A0:
  ; XREF IN: 0x00005178(Code_Near_Jump)
  000051A0  7FE27230          bclr    #3, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  000051A4  01006B00E286      mov.l   @0xFFFFE286:16, er0  ; XREF OUT: 0xFFFFE286
  000051AA  01006B80E2A0      mov.l   er0, @0xFFFFE2A0:16  ; XREF OUT: 0xFFFFE2A0
  000051B0  7A0000FFE286      mov.l   #unk_FFE286, er0  ; XREF OUT: 0x00FFE286:unk_FFE286
  000051B6  5E004B84          jsr     sub_4B84:24  ; XREF OUT: 0x00004B84:sub_4B84
loc_51BA:
  ; XREF IN: 0x0000519E(Code_Near_Jump)
  000051BA  7FE27030          bset    #3, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
loc_51BE:
  ; XREF IN: 0x00005176(Code_Near_Jump)
  000051BE  6A08E2AF          mov.b   @0xFFFFE2AF:16, r0l  ; XREF OUT: 0xFFFFE2AF
  000051C2  6A00E2AC          mov.b   @0xFFFFE2AC:16, r0h  ; XREF OUT: 0xFFFFE2AC
  000051C6  1C80              cmp.b   r0l, r0h
  000051C8  4744              beq     loc_520E:8  ; XREF OUT: 0x0000520E:loc_520E
  000051CA  6A10E2AC7700      bld     #0, @0xFFFFE2AC:16  ; XREF OUT: 0xFFFFE2AC
  000051D0  7FE46700          bst     #0, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  000051D4  6A10E2AC7710      bld     #1, @0xFFFFE2AC:16  ; XREF OUT: 0xFFFFE2AC
  000051DA  7FE46710          bst     #1, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  000051DE  6A10E2AC7720      bld     #2, @0xFFFFE2AC:16  ; XREF OUT: 0xFFFFE2AC
  000051E4  7FE46720          bst     #2, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  000051E8  6A10E2AC7730      bld     #3, @0xFFFFE2AC:16  ; XREF OUT: 0xFFFFE2AC
  000051EE  7FE46730          bst     #3, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  000051F2  6A10E2AC7740      bld     #4, @0xFFFFE2AC:16  ; XREF OUT: 0xFFFFE2AC
  000051F8  7FE46740          bst     #4, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  000051FC  6A10E2AC7750      bld     #5, @0xFFFFE2AC:16  ; XREF OUT: 0xFFFFE2AC
  00005202  7FE46750          bst     #5, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00005206  6A09E2AC          mov.b   @0xFFFFE2AC:16, r1l  ; XREF OUT: 0xFFFFE2AC
  0000520A  6A89E2AF          mov.b   r1l, @0xFFFFE2AF:16  ; XREF OUT: 0xFFFFE2AF
loc_520E:
  ; XREF IN: 0x000051C8(Code_Near_Jump)
  0000520E  6A08E2AE          mov.b   @0xFFFFE2AE:16, r0l  ; XREF OUT: 0xFFFFE2AE
  00005212  6A00E2AB          mov.b   @0xFFFFE2AB:16, r0h  ; XREF OUT: 0xFFFFE2AB
  00005216  1C80              cmp.b   r0l, r0h
  00005218  4726              beq     loc_5240:8  ; XREF OUT: 0x00005240:loc_5240
  0000521A  6A10E2AB7700      bld     #0, @0xFFFFE2AB:16  ; XREF OUT: 0xFFFFE2AB
  00005220  7FE16700          bst     #0, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  00005224  6A10E2AB7730      bld     #3, @0xFFFFE2AB:16  ; XREF OUT: 0xFFFFE2AB
  0000522A  7FE16730          bst     #3, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  0000522E  6A10E2AB7740      bld     #4, @0xFFFFE2AB:16  ; XREF OUT: 0xFFFFE2AB
  00005234  7FE16740          bst     #4, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  00005238  6A09E2AB          mov.b   @0xFFFFE2AB:16, r1l  ; XREF OUT: 0xFFFFE2AB
  0000523C  6A89E2AE          mov.b   r1l, @0xFFFFE2AE:16  ; XREF OUT: 0xFFFFE2AE
loc_5240:
  ; XREF IN: 0x00005218(Code_Near_Jump)
  00005240  6A08E2B0          mov.b   @0xFFFFE2B0:16, r0l  ; XREF OUT: 0xFFFFE2B0
  00005244  6A00E2AD          mov.b   @0xFFFFE2AD:16, r0h  ; XREF OUT: 0xFFFFE2AD
  00005248  1C80              cmp.b   r0l, r0h
  0000524A  4712              beq     loc_525E:8  ; XREF OUT: 0x0000525E:loc_525E
  0000524C  6A10E2AD7770      bld     #7, @0xFFFFE2AD:16  ; XREF OUT: 0xFFFFE2AD
  00005252  7FE56770          bst     #7, @0xFFFFFFE5:8  ; XREF OUT: 0xFFFFFFE5
  00005256  6A09E2AD          mov.b   @0xFFFFE2AD:16, r1l  ; XREF OUT: 0xFFFFE2AD
  0000525A  6A89E2B0          mov.b   r1l, @0xFFFFE2B0:16  ; XREF OUT: 0xFFFFE2B0
loc_525E:
  ; XREF IN: 0x0000524A(Code_Near_Jump)
  0000525E  7917000E          add.w   #0xE, r7
  00005262  01206D76          ldm.l   @sp+, er4-er6
  00005266  01006D72          pop.l   er2
  0000526A  5470              rts
loc_526C:
  ; XREF IN: 0x00004E32(Code_Near_Jump)
  0000526C  01006DF2          push.l  er2
  00005270  01206DF4          stm.l   er4-er6, @-sp
  00005274  79370006          sub.w   #6, r7
  00005278  6A08E298          mov.b   @0xFFFFE298:16, r0l  ; XREF OUT: 0xFFFFE298
  0000527C  A809              cmp.b   #9, r0l
  0000527E  58700210          beq     loc_5492:16  ; XREF OUT: 0x00005492:loc_5492
  00005282  1AE6              sub.l   er6, er6
  00005284  0C8E              mov.b   r0l, r6l
  00005286  0FE0              mov.l   er6, er0
  00005288  1030              shll.l  er0
  0000528A  78006B20000062B4  mov.w   @(0x62B4:32,er0), r0
  00005292  17F0              exts.l  er0
  00005294  7A10000664B8      add.l   #0x664B8, er0
  0000529A  0F82              mov.l   er0, er2
  0000529C  1888              sub.b   r0l, r0l
  0000529E  6A10E29E7770      bld     #7, @0xFFFFE29E:16  ; XREF OUT: 0xFFFFE29E
  000052A4  6708              bst     #0, r0l
  000052A6  FC0A              mov.b   #0xA, r4l
  000052A8  50C0              mulxu.b r4l, r0
  000052AA  1770              extu.l  er0
  000052AC  0AE0              add.l   er6, er0
  000052AE  78006A2E000062C8  mov.b   @(0x62C8:32,er0), r6l
  000052B6  4A10              bpl     loc_52C8:8  ; XREF OUT: 0x000052C8:loc_52C8
  000052B8  6B00E29C          mov.w   @0xFFFFE29C:16, r0  ; XREF OUT: 0xFFFFE29C
  000052BC  1770              extu.l  er0
  000052BE  736E              btst    #6, r6l
  000052C0  4604              bne     loc_52C6:8  ; XREF OUT: 0x000052C6:loc_52C6
  000052C2  0A82              add.l   er0, er2
  000052C4  4002              bra     loc_52C8:8  ; XREF OUT: 0x000052C8:loc_52C8
loc_52C6:
  ; XREF IN: 0x000052C0(Code_Near_Jump)
  000052C6  1A82              sub.l   er0, er2
loc_52C8:
  ; XREF IN: 0x000052B6(Code_Near_Jump), 0x000052C4(Code_Near_Jump)
  000052C8  735E              btst    #5, r6l
  000052CA  471C              beq     loc_52E8:8  ; XREF OUT: 0x000052E8:loc_52E8
  000052CC  1A80              sub.l   er0, er0
  000052CE  6A08E299          mov.b   @0xFFFFE299:16, r0l  ; XREF OUT: 0xFFFFE299
  000052D2  1030              shll.l  er0
  000052D4  78006B2000006294  mov.w   @(0x6294:32,er0), r0
  000052DC  1770              extu.l  er0
  000052DE  734E              btst    #4, r6l
  000052E0  4604              bne     loc_52E6:8  ; XREF OUT: 0x000052E6:loc_52E6
  000052E2  0A82              add.l   er0, er2
  000052E4  4002              bra     loc_52E8:8  ; XREF OUT: 0x000052E8:loc_52E8
loc_52E6:
  ; XREF IN: 0x000052E0(Code_Near_Jump)
  000052E6  1A82              sub.l   er0, er2
loc_52E8:
  ; XREF IN: 0x000052CA(Code_Near_Jump), 0x000052E4(Code_Near_Jump)
  000052E8  733E              btst    #3, r6l
  000052EA  4714              beq     loc_5300:8  ; XREF OUT: 0x00005300:loc_5300
  000052EC  1A80              sub.l   er0, er0
  000052EE  6A08E29A          mov.b   @0xFFFFE29A:16, r0l  ; XREF OUT: 0xFFFFE29A
  000052F2  1030              shll.l  er0
  000052F4  78006B200000629A  mov.w   @(0x629A:32,er0), r0
  000052FC  1770              extu.l  er0
  000052FE  1A82              sub.l   er0, er2
loc_5300:
  ; XREF IN: 0x000052EA(Code_Near_Jump)
  00005300  1900              sub.w   r0, r0
  00005302  69F0              mov.w   r0, @sp
  00005304  01006FF20002      mov.l   er2, @(2:16,sp)
  0000530A  79020015          mov.w   #0x15, r2
  0000530E  4014              bra     loc_5324:8  ; XREF OUT: 0x00005324:loc_5324
loc_5310:
  ; XREF IN: 0x00005328(Code_Near_Jump)
  00005310  01006F700002      mov.l   @(2:16,sp), er0
  00005316  010069F0          mov.l   er0, @sp
  0000531A  1900              sub.w   r0, r0
  0000531C  6FF00004          mov.w   r0, @(0x16+var_12:16,sp)
  00005320  79320010          sub.w   #0x10, r2
loc_5324:
  ; XREF IN: 0x0000530E(Code_Near_Jump)
  00005324  79220010          cmp.w   #0x10, r2
  00005328  44E6              bcc     loc_5310:8  ; XREF OUT: 0x00005310:loc_5310
  0000532A  0D22              mov.w   r2, r2
  0000532C  58700086          beq     loc_53B6:16  ; XREF OUT: 0x000053B6:loc_53B6
  00005330  6F760004          mov.w   @(0x16+var_12:16,sp), r6
  00005334  1776              extu.l  er6
  00005336  0D20              mov.w   r2, r0
  00005338  1770              extu.l  er0
  0000533A  0C89              mov.b   r0l, r1l
  0000533C  0FE0              mov.l   er6, er0
  0000533E  A920              cmp.b   #0x20, r1l ; ' '
  00005340  4B04              bmi     loc_5346:8  ; XREF OUT: 0x00005346:loc_5346
  00005342  1A80              sub.l   er0, er0
  00005344  4028              bra     loc_536E:8  ; XREF OUT: 0x0000536E:loc_536E
loc_5346:
  ; XREF IN: 0x00005340(Code_Near_Jump)
  00005346  7349              btst    #4, r1l
  00005348  4704              beq     loc_534E:8  ; XREF OUT: 0x0000534E:loc_534E
  0000534A  0D08              mov.w   r0, e0
  0000534C  1900              sub.w   r0, r0
loc_534E:
  ; XREF IN: 0x00005348(Code_Near_Jump)
  0000534E  7339              btst    #3, r1l
  00005350  4708              beq     loc_535A:8  ; XREF OUT: 0x0000535A:loc_535A
  00005352  1070              shll.l  #2, er0
  00005354  1070              shll.l  #2, er0
  00005356  1070              shll.l  #2, er0
loc_5358:
  ; XREF IN: 0x000062DA(Data_Offset)
  00005358  1070              shll.l  #2, er0
loc_535A:
  ; XREF IN: 0x00005350(Code_Near_Jump)
  0000535A  7329              btst    #2, r1l
  0000535C  4704              beq     loc_5362:8  ; XREF OUT: 0x00005362:loc_5362
  0000535E  1070              shll.l  #2, er0
  00005360  1070              shll.l  #2, er0
loc_5362:
  ; XREF IN: 0x0000535C(Code_Near_Jump)
  00005362  7319              btst    #1, r1l
  00005364  4702              beq     loc_5368:8  ; XREF OUT: 0x00005368:loc_5368
  00005366  1070              shll.l  #2, er0
loc_5368:
  ; XREF IN: 0x00005364(Code_Near_Jump)
  00005368  7309              btst    #0, r1l
  0000536A  4702              beq     loc_536E:8  ; XREF OUT: 0x0000536E:loc_536E
  0000536C  1030              shll.l  er0
loc_536E:
  ; XREF IN: 0x00005344(Code_Near_Jump), 0x0000536A(Code_Near_Jump)
  0000536E  0F86              mov.l   er0, er6
  00005370  6FF00004          mov.w   r0, @(0x16+var_12:16,sp)
  00005374  01006970          mov.l   @sp, er0
  00005378  0CA9              mov.b   r2l, r1l
  0000537A  A920              cmp.b   #0x20, r1l ; ' '
  0000537C  4B04              bmi     loc_5382:8  ; XREF OUT: 0x00005382:loc_5382
  0000537E  1A80              sub.l   er0, er0
  00005380  4028              bra     loc_53AA:8  ; XREF OUT: 0x000053AA:loc_53AA
loc_5382:
  ; XREF IN: 0x0000537C(Code_Near_Jump)
  00005382  7349              btst    #4, r1l
  00005384  4704              beq     loc_538A:8  ; XREF OUT: 0x0000538A:loc_538A
  00005386  0D08              mov.w   r0, e0
  00005388  1900              sub.w   r0, r0
loc_538A:
  ; XREF IN: 0x00005384(Code_Near_Jump)
  0000538A  7339              btst    #3, r1l
  0000538C  4708              beq     loc_5396:8  ; XREF OUT: 0x00005396:loc_5396
  0000538E  1070              shll.l  #2, er0
  00005390  1070              shll.l  #2, er0
  00005392  1070              shll.l  #2, er0
  00005394  1070              shll.l  #2, er0
loc_5396:
  ; XREF IN: 0x0000538C(Code_Near_Jump)
  00005396  7329              btst    #2, r1l
  00005398  4704              beq     loc_539E:8  ; XREF OUT: 0x0000539E:loc_539E
  0000539A  1070              shll.l  #2, er0
  0000539C  1070              shll.l  #2, er0
loc_539E:
  ; XREF IN: 0x00005398(Code_Near_Jump)
  0000539E  7319              btst    #1, r1l
  000053A0  4702              beq     loc_53A4:8  ; XREF OUT: 0x000053A4:loc_53A4
  000053A2  1070              shll.l  #2, er0
loc_53A4:
  ; XREF IN: 0x000053A0(Code_Near_Jump)
  000053A4  7309              btst    #0, r1l
  000053A6  4702              beq     loc_53AA:8  ; XREF OUT: 0x000053AA:loc_53AA
  000053A8  1030              shll.l  er0
loc_53AA:
  ; XREF IN: 0x00005380(Code_Near_Jump), 0x000053A6(Code_Near_Jump)
  000053AA  0DE1              mov.w   e6, r1
  000053AC  1999              sub.w   e1, e1
  000053AE  01F06410          or.l    er1, er0
  000053B2  010069F0          mov.l   er0, @sp
loc_53B6:
  ; XREF IN: 0x0000532C(Code_Near_Jump)
  000053B6  01006F710002      mov.l   @(2:16,sp), er1
  000053BC  0F92              mov.l   er1, er2
  000053BE  7A1200009DB7      add.l   #0x9DB7, er2
  000053C4  1F92              cmp.l   er1, er2
  000053C6  4406              bcc     loc_53CE:8  ; XREF OUT: 0x000053CE:loc_53CE
  000053C8  6970              mov.w   @sp, r0
  000053CA  0B50              inc.w   #1, r0
  000053CC  69F0              mov.w   r0, @sp
loc_53CE:
  ; XREF IN: 0x000053C6(Code_Near_Jump)
  000053CE  01006FF20002      mov.l   er2, @(2:16,sp)
  000053D4  01006976          mov.l   @sp, er6
  000053D8  0FE0              mov.l   er6, er0
  000053DA  1AD5              sub.l   er5, er5
  000053DC  FDFA              mov.b   #0xFA, r5l
  000053DE  0FD1              mov.l   er5, er1
  000053E0  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  000053E4  010069F0          mov.l   er0, @sp
  000053E8  6F720004          mov.w   @(0x16+var_12:16,sp), r2
  000053EC  1772              extu.l  er2
  000053EE  0FE0              mov.l   er6, er0
  000053F0  0FD1              mov.l   er5, er1
  000053F2  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  000053F6  0F90              mov.l   er1, er0
  000053F8  0D08              mov.w   r0, e0
  000053FA  1900              sub.w   r0, r0
  000053FC  0AA0              add.l   er2, er0
  000053FE  0FD1              mov.l   er5, er1
  00005400  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  00005404  6FF00004          mov.w   r0, @(0x16+var_12:16,sp)
  00005408  01006976          mov.l   @sp, er6
  0000540C  0FE0              mov.l   er6, er0
  0000540E  79050143          mov.w   #0x143, r5
  00005412  0FD1              mov.l   er5, er1
  00005414  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  00005418  010069F0          mov.l   er0, @sp
  0000541C  6F720004          mov.w   @(0x16+var_12:16,sp), r2
  00005420  1772              extu.l  er2
  00005422  0FD1              mov.l   er5, er1
  00005424  0FE0              mov.l   er6, er0
  00005426  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  0000542A  0F90              mov.l   er1, er0
  0000542C  0D08              mov.w   r0, e0
  0000542E  1900              sub.w   r0, r0
  00005430  0AA0              add.l   er2, er0
  00005432  0FD1              mov.l   er5, er1
  00005434  5E006098          jsr     sub_6098:24  ; XREF OUT: 0x00006098:sub_6098
  00005438  6FF00004          mov.w   r0, @(0x16+var_12:16,sp)
  0000543C  01006F720002      mov.l   @(2:16,sp), er2
  00005442  0FA6              mov.l   er2, er6
  00005444  01006B05E2A4      mov.l   @0xFFFFE2A4:16, er5  ; XREF OUT: 0xFFFFE2A4
  0000544A  1FA5              cmp.l   er2, er5
  0000544C  4762              beq     loc_54B0:8  ; XREF OUT: 0x000054B0:loc_54B0
  0000544E  0FA2              mov.l   er2, er2
  00005450  474A              beq     loc_549C:8  ; XREF OUT: 0x0000549C:loc_549C
  00005452  01006B82E2A4      mov.l   er2, @0xFFFFE2A4:16  ; XREF OUT: 0xFFFFE2A4
  00005458  0FA0              mov.l   er2, er0
  0000545A  1070              shll.l  #2, er0
  0000545C  0D81              mov.w   e0, r1
  0000545E  0D16              mov.w   r1, r6
  00005460  0D28              mov.w   r2, e0
  00005462  79683FFF          and.w   #0x3FFF, e0
  00005466  79028000          mov.w   #0x8000, r2
  0000546A  6A10E2A87330      btst    #3, @0xFFFFE2A8:16  ; XREF OUT: 0xFFFFE2A8
  00005470  4702              beq     loc_5474:8  ; XREF OUT: 0x00005474:loc_5474
  00005472  F240              mov.b   #0x40, r2h ; '@'
loc_5474:
  ; XREF IN: 0x00005470(Code_Near_Jump)
  00005474  0D20              mov.w   r2, r0
  00005476  6480              or.w    e0, r0
  00005478  5E004BDC          jsr     sub_4BDC:24  ; XREF OUT: 0x00004BDC:sub_4BDC
  0000547C  6462              or.w    r6, r2
  0000547E  0D20              mov.w   r2, r0
  00005480  5E004BDC          jsr     sub_4BDC:24  ; XREF OUT: 0x00004BDC:sub_4BDC
  00005484  6A18E2A87130      bnot    #3, @0xFFFFE2A8:16  ; XREF OUT: 0xFFFFE2A8
  0000548A  6A18E2A97260      bclr    #6, @0xFFFFE2A9:16  ; XREF OUT: 0xFFFFE2A9
  00005490  4016              bra     loc_54A8:8  ; XREF OUT: 0x000054A8:loc_54A8
loc_5492:
  ; XREF IN: 0x0000527E(Code_Near_Jump)
  00005492  1AA2              sub.l   er2, er2
  00005494  01006B01E2A4      mov.l   @0xFFFFE2A4:16, er1  ; XREF OUT: 0xFFFFE2A4
  0000549A  4714              beq     loc_54B0:8  ; XREF OUT: 0x000054B0:loc_54B0
loc_549C:
  ; XREF IN: 0x00005450(Code_Near_Jump)
  0000549C  01006B82E2A4      mov.l   er2, @0xFFFFE2A4:16  ; XREF OUT: 0xFFFFE2A4
  000054A2  6A18E2A97060      bset    #6, @0xFFFFE2A9:16  ; XREF OUT: 0xFFFFE2A9
loc_54A8:
  ; XREF IN: 0x00005490(Code_Near_Jump)
  000054A8  6B00E2A8          mov.w   @0xFFFFE2A8:16, r0  ; XREF OUT: 0xFFFFE2A8
  000054AC  5E004BDC          jsr     sub_4BDC:24  ; XREF OUT: 0x00004BDC:sub_4BDC
loc_54B0:
  ; XREF IN: 0x0000544C(Code_Near_Jump), 0x0000549A(Code_Near_Jump)
  000054B0  79170006          add.w   #6, r7
  000054B4  01206D76          ldm.l   @sp+, er4-er6
  000054B8  01006D72          pop.l   er2
  000054BC  5470              rts

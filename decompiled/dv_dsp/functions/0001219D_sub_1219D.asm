; ============================================================================
; Function: sub_1219D
; Address:  0x0001219D - 0x00012256 (size=185 bytes, chunks=1)
; Callers (3):
;   <- 0x0001284E (sub_12737) [Code_Near_Call]
;   <- 0x00012ADA (sub_12A5F) [Code_Near_Call]
;   <- 0x00012D4B (sub_12B3D) [Code_Near_Call]
; Callees (2):
;   -> 0x00011F4C (sub_11F4C) [Code_Near_Call]
;   -> 0x00013B17 (sub_13B17) [Code_Near_Call]
; ============================================================================

sub_1219D:
  ; XREF IN: 0x0001284E(Code_Near_Call), 0x00012ADA(Code_Near_Call), 0x00012D4B(Code_Near_Call)
  0001219D  5066              psh     T2
  0001219F  F0310001004A27    cmp     *(#word_944E) == #1, TC1  ; XREF OUT: 0x0000944E:word_944E
  000121A6  3C04              mov     #0, T0
  000121A8  9EE4              xccpart TC1
  000121AA  7600A098          mov     #0A0h, AR1
  000121AE  A631018389        mov     *(#word_30712), T2  ; XREF OUT: 0x00030712:word_30712
  000121B3  126494            cmpu    T2 < AR1, TC1
  000121B6  21                || nop
  000121B7  3C06              mov     #0, T2
  000121B9  9EF4              xccpart !TC1
  000121BB  A531004A0C        mov     *(#word_9418), T1  ; XREF OUT: 0x00009418:word_9418
  000121C0  08FD89            call    sub_11F4C  ; XREF OUT: 0x00011F4C:sub_11F4C
  000121C3  AA31018388        mov     *(#word_30710), AR2  ; XREF OUT: 0x00030710:word_30710
  000121C8  3249              abs     T0, AR1
  000121CA  12A890            cmp     AR2 >= AR1, TC1
  000121CD  21                || nop
  000121CE  9674              xcc     !TC1
  000121D0  C931018388        mov     AR1, *(#word_30710)  ; XREF OUT: 0x00030710:word_30710
  000121D5  EC318E018000      amar    *(#word_30000), XAR0  ; XREF OUT: 0x00030000:word_30000
  000121DB  7DFFFF16          and     #0FFFFh, T2, AC1
  000121DF  9080              mov     XAR0, AC0
  000121E1  2410              add     AC1, AC0
  000121E3  900B              mov     AC0, XAR3
  000121E5  18FF14            and     #0FFh, T0, AC1
  000121E8  C16D02E2          mov     AC1, *AR3(#2E2h)
  000121EC  4016              add     #1, T2
  000121EE  9080              mov     XAR0, AC0
  000121F0  7DFFFF16          and     #0FFFFh, T2, AC1
  000121F4  2410              add     AC1, AC0
  000121F6  900B              mov     AC0, XAR3
  000121F8  2241              mov     T0, AC1
  000121FA  105538            sfts    AC1, #-8
  000121FD  18FF11            and     #0FFh, AC1, AC1
  00012200  C16D02E2          mov     AC1, *AR3(#2E2h)
  00012204  7600A098          mov     #0A0h, AR1
  00012208  4016              add     #1, T2
  0001220A  126494            cmpu    T2 < AR1, TC1
  0001220D  21                || nop
  0001220E  046436            bcc     loc_12247, TC1  ; XREF OUT: 0x00012247:loc_12247
  00012211  EC31BE005224      amar    *(#word_A448), XAR3  ; XREF OUT: 0x0000A448:word_A448
  00012217  AA31018388        mov     *(#word_30710), AR2  ; XREF OUT: 0x00030710:word_30710
  0001221C  3C06              mov     #0, T2
  0001221E  1601B9            mov     #1Bh, BRC0
  00012221  0E0008            rptb    loc_1222E  ; XREF OUT: 0x0001222E:loc_1222E
  00012224  3D0C              || mov #0, AR4
  00012226  A961              mov     *AR3, AR1
  00012228  12A490            cmp     AR2 < AR1, TC1
  0001222B  21                || nop
  0001222C  6264              bcc     loc_12232, TC1  ; XREF OUT: 0x00012232:loc_12232
loc_1222E:
  ; XREF IN: 0x00012221(Data_Informational)
  0001222E  B463              amar    *AR3+
  00012230  411C              || add #1, AR4
loc_12232:
  ; XREF IN: 0x0001222C(Code_Near_Jump)
  00012232  CC31018388        mov     AR4, *(#word_30710)  ; XREF OUT: 0x00030710:word_30710
  00012237  B40F02E2          amar    *+AR0(#2E2h)
  0001223B  22C4              mov     AR4, T0
  0001223D  6C013B17          call    sub_13B17  ; XREF OUT: 0x00013B17:sub_13B17
  00012241  E63100018388      mov     #0, *(#word_30710)  ; XREF OUT: 0x00030710:word_30710
loc_12247:
  ; XREF IN: 0x0001220E(Code_Near_Jump)
  00012247  C631018389        mov     T2, *(#word_30712)  ; XREF OUT: 0x00030712:word_30712
  0001224C  E6310001838A      mov     #0, *(#word_30714)  ; XREF OUT: 0x00030714:word_30714
  00012252  5062              pop     T2
  00012254  4804              ret

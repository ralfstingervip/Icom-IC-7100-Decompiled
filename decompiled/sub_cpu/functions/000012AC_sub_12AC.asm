; ============================================================================
; Function: sub_12AC
; Address:  0x000012AC - 0x000012E4 (size=56 bytes, chunks=1)
; Callers (1):
;   <- 0x00001498 (sub_1452) [Code_Near_Call]
; Callees (2):
;   -> 0x00001196 (sub_1196) [Code_Near_Call]
;   -> 0x00001292 (sub_1292) [Code_Near_Call]
; ============================================================================

sub_12AC:
  ; XREF IN: 0x00001498(Code_Near_Call)
  000012AC  01206DF4          stm.l   er4-er6, @-sp
  000012B0  1B87              subs    #2, sp
  000012B2  0F84              mov.l   er0, er4
  000012B4  FE01              mov.b   #1, r6l
  000012B6  7A0500061A80      mov.l   #0x61A80, er5
loc_12BC:
  ; XREF IN: 0x000012D8(Code_Near_Jump)
  000012BC  1B75              dec.l   #1, er5
  000012BE  0FF0              mov.l   sp, er0
  000012C0  5E001196          jsr     sub_1196:24  ; XREF OUT: 0x00001196:sub_1196
  000012C4  0C88              mov.b   r0l, r0l
  000012C6  4608              bne     loc_12D0:8  ; XREF OUT: 0x000012D0:loc_12D0
  000012C8  6879              mov.b   @sp, r1l
  000012CA  68C9              mov.b   r1l, @er4
  000012CC  18EE              sub.b   r6l, r6l
  000012CE  400A              bra     loc_12DA:8  ; XREF OUT: 0x000012DA:loc_12DA
loc_12D0:
  ; XREF IN: 0x000012C6(Code_Near_Jump)
  000012D0  79000001          mov.w   #1, r0
  000012D4  55BC              bsr     sub_1292:8  ; XREF OUT: 0x00001292:sub_1292
  000012D6  0FD5              mov.l   er5, er5
  000012D8  46E2              bne     loc_12BC:8  ; XREF OUT: 0x000012BC:loc_12BC
loc_12DA:
  ; XREF IN: 0x000012CE(Code_Near_Jump)
  000012DA  0CE8              mov.b   r6l, r0l
  000012DC  0BF7              inc.l   #2, sp
  000012DE  01206D76          ldm.l   @sp+, er4-er6
  000012E2  5470              rts

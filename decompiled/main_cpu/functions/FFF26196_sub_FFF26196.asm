; ============================================================================
; Function: sub_FFF26196
; Address:  0xFFF26196 - 0xFFF261CE (size=56 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF26285 (sub_FFF261D8) [Code_Near_Call]
;   <- 0xFFF265F5 (sub_FFF2652E) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4552D (sub_FFF4552D) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9E832: 'V Err '
; ============================================================================

sub_FFF26196:
  ; XREF IN: 0xFFF26285(Code_Near_Call), 0xFFF265F5(Code_Near_Call)
  FFF26196  7EA6              push.l  r6
  FFF26198  60C0              sub     #0Ch, sp
  FFF2619A  EF16              mov.l   r1, r6
  FFF2619C  0591F301          bsr.a   sub_FFF4552D  ; XREF OUT: 0xFFF4552D:sub_FFF4552D
  FFF261A0  EF12              mov.l   r1, r2
  FFF261A2  EF01              mov.l   sp, r1
  FFF261A4  6633              mov.l   #3, r3
  FFF261A6  056448FF          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF261AA  EF02              mov.l   sp, r2
  FFF261AC  710104            add     #0Ch+var_8, sp, r1
  FFF261AF  6633              mov.l   #3, r3
  FFF261B1  05214BFF          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF261B5  EF61              mov.l   r6, r1
  FFF261B7  FB2232E8F9FF      mov.l   #aVErr, r2; "V Err "  ; XREF OUT: 0xFFF9E832:aVErr
  FFF261BD  6663              mov.l   #6, r3
  FFF261BF  7F8F              smovf
  FFF261C1  716106            add     #6, r6, r1
  FFF261C4  710207            add     #0Ch+var_5, sp, r2
  FFF261C7  6633              mov.l   #3, r3
  FFF261C9  7F8F              smovf
  FFF261CB  3F6604            rtsd    #10h, r6-r6

; ============================================================================
; Function: sub_FFF522DE
; Address:  0xFFF522DE - 0xFFF52319 (size=59 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF389D0 (sub_FFF389CC) [Code_Near_Call]
;   <- 0xFFF38A73 (sub_FFF38A6F) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF2B2D0 (sub_FFF2B2D0) [Code_Near_Call]
;   -> 0xFFF4D115 (sub_FFF4D115) [Code_Near_Call]
;   -> 0xFFF4D1E5 (sub_FFF4D1E5) [Code_Near_Call]
;   -> 0xFFF4D23C (sub_FFF4D23C) [Code_Near_Call]
; ============================================================================

sub_FFF522DE:
  ; XREF IN: 0xFFF389D0(Code_Near_Call), 0xFFF38A73(Code_Near_Call)
  FFF522DE  6E67              pushm   r6-r7
  FFF522E0  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF522E6  B83E              movu.w  2[r3], r6
  FFF522E8  6607              mov.l   #0, r7
  FFF522EA  06C93602          add     4[r3].uw, r6
  FFF522EE  05E28FFD          bsr.a   sub_FFF2B2D0  ; XREF OUT: 0xFFF2B2D0:sub_FFF2B2D0
  FFF522F2  6101              cmp     #0, r1
  FFF522F4  2020              beq.b   loc_FFF52314  ; XREF OUT: 0xFFF52314:loc_FFF52314
  FFF522F6  051FAEFF          bsr.a   sub_FFF4D115  ; XREF OUT: 0xFFF4D115:sub_FFF4D115
  FFF522FA  5F66              movu.w  r6, r6
  FFF522FC  4716              cmp     r1, r6
  FFF522FE  1B                bne.s   loc_FFF52301  ; XREF OUT: 0xFFF52301:loc_FFF52301
  FFF522FF  6617              mov.l   #1, r7
loc_FFF52301:
  ; XREF IN: 0xFFF522FE(Code_Near_Jump)
  FFF52301  05E4AEFF          bsr.a   sub_FFF4D1E5  ; XREF OUT: 0xFFF4D1E5:sub_FFF4D1E5
  FFF52305  6111              cmp     #1, r1
  FFF52307  210D              bne.b   loc_FFF52314  ; XREF OUT: 0xFFF52314:loc_FFF52314
  FFF52309  6611              mov.l   #1, r1
  FFF5230B  0531AFFF          bsr.a   sub_FFF4D23C  ; XREF OUT: 0xFFF4D23C:sub_FFF4D23C
  FFF5230F  4716              cmp     r1, r6
  FFF52311  1B                bne.s   loc_FFF52314  ; XREF OUT: 0xFFF52314:loc_FFF52314
  FFF52312  6617              mov.l   #1, r7
loc_FFF52314:
  ; XREF IN: 0xFFF522F4(Code_Near_Jump), 0xFFF52307(Code_Near_Jump), 0xFFF52311(Code_Near_Jump)
  FFF52314  EF71              mov.l   r7, r1
  FFF52316  3F6702            rtsd    #8, r6-r7

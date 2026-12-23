; ============================================================================
; Function: sub_FFF54932
; Address:  0xFFF54932 - 0xFFF5498B (size=89 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1149A (sub_FFF11420) [Code_Near_Call]
;   <- 0xFFF30570 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF3116C (sub_FFF31101) [Code_Near_Call]
;   <- 0xFFF51F0B (sub_FFF51E7A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4311E (sub_FFF4311E) [Code_Near_Call]
;   -> 0xFFF43139 (sub_FFF43139) [Code_Near_Call]
; ============================================================================

sub_FFF54932:
  ; XREF IN: 0xFFF1149A(Code_Near_Call), 0xFFF30570(Code_Near_Call), 0xFFF3116C(Code_Near_Call), 0xFFF51F0B(Code_Near_Call)
  FFF54932  6E67              pushm   r6-r7
  FFF54934  EF27              mov.l   r2, r7
  FFF54936  EF16              mov.l   r1, r6
  FFF54938  05E6E7FE          bsr.a   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF5493C  FB427C0F0000      mov.l   #byte_F7C, r4  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54942  594527            movu.b  27h[r4], r5
  FFF54945  6145              cmp     #4, r5
  FFF54947  17                beq.s   loc_FFF5494E  ; XREF OUT: 0xFFF5494E:loc_FFF5494E
  FFF54948  6105              cmp     #0, r5
  FFF5494A  2021              beq.b   loc_FFF5496B  ; XREF OUT: 0xFFF5496B:loc_FFF5496B
  FFF5494C  2E29              bra.b   loc_FFF54975  ; XREF OUT: 0xFFF54975:loc_FFF54975
loc_FFF5494E:
  ; XREF IN: 0xFFF54947(Code_Near_Jump)
  FFF5494E  FB22880F0000      mov.l   #byte_F88, r2  ; XREF OUT: 0x00000F88:byte_F88
  FFF54954  E12604            mov.l   10h[r2], [r6]
  FFF54957  C12714            mov.b   14h[r2], [r7]
  FFF5495A  712210            add     #10h, r2, r2
  FFF5495D  FB12AC0F0000      mov.l   #byte_FAC, r1  ; XREF OUT: 0x00000FAC:byte_FAC
  FFF54963  6683              mov.l   #8, r3
  FFF54965  6616              mov.l   #1, r6
  FFF54967  7F8F              smovf
  FFF54969  2E19              bra.b   loc_FFF54982  ; XREF OUT: 0xFFF54982:loc_FFF54982
loc_FFF5496B:
  ; XREF IN: 0xFFF5494A(Code_Near_Jump)
  FFF5496B  F866FF            mov.l   #-1, [r6]
  FFF5496E  F874FF            mov.b   #-1, [r7]
  FFF54971  6606              mov.l   #0, r6
  FFF54973  2E0F              bra.b   loc_FFF54982  ; XREF OUT: 0xFFF54982:loc_FFF54982
loc_FFF54975:
  ; XREF IN: 0xFFF5494C(Code_Near_Jump)
  FFF54975  FB42AC0F0000      mov.l   #byte_FAC, r4  ; XREF OUT: 0x00000FAC:byte_FAC
  FFF5497B  E046              mov.l   [r4], [r6]
  FFF5497D  C14704            mov.b   4[r4], [r7]
  FFF54980  6616              mov.l   #1, r6
loc_FFF54982:
  ; XREF IN: 0xFFF54969(Code_Near_Jump), 0xFFF54973(Code_Near_Jump)
  FFF54982  05B7E7FE          bsr.a   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
  FFF54986  EF61              mov.l   r6, r1
  FFF54988  3F6702            rtsd    #8, r6-r7

; ============================================================================
; Function: sub_FFF162F9
; Address:  0xFFF162F9 - 0xFFF1632A (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF15A7E (sub_FFF158E9) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF16403 (sub_FFF16403) [Code_Near_Call]
;   -> 0xFFF1647D (sub_FFF1647D) [Code_Near_Call]
; ============================================================================

sub_FFF162F9:
  ; XREF IN: 0xFFF15A7E(Code_Near_Call)
  FFF162F9  6E67              pushm   r6-r7
  FFF162FB  FB72E8050000      mov.l   #byte_5E8, r7  ; XREF OUT: 0x000005E8:byte_5E8
  FFF16301  B27D              movu.b  9[r7], r5
  FFF16303  6626              mov.l   #2, r6
  FFF16305  6185              cmp     #8, r5
  FFF16307  211E              bne.b   loc_FFF16325  ; XREF OUT: 0xFFF16325:loc_FFF16325
  FFF16309  5875              movu.b  [r7], r5
  FFF1630B  6105              cmp     #0, r5
  FFF1630D  210D              bne.b   loc_FFF1631A  ; XREF OUT: 0xFFF1631A:loc_FFF1631A
  FFF1630F  39F400            bsr.w   sub_FFF16403  ; XREF OUT: 0xFFF16403:sub_FFF16403
  FFF16312  6101              cmp     #0, r1
  FFF16314  2111              bne.b   loc_FFF16325  ; XREF OUT: 0xFFF16325:loc_FFF16325
  FFF16316  F87401            mov.b   #1, [r7]
  FFF16319  0A                bra.s   loc_FFF16323  ; XREF OUT: 0xFFF16323:loc_FFF16323
loc_FFF1631A:
  ; XREF IN: 0xFFF1630D(Code_Near_Jump)
  FFF1631A  396301            bsr.w   sub_FFF1647D  ; XREF OUT: 0xFFF1647D:sub_FFF1647D
  FFF1631D  6101              cmp     #0, r1
  FFF1631F  1E                bne.s   loc_FFF16325  ; XREF OUT: 0xFFF16325:loc_FFF16325
  FFF16320  F87400            mov.b   #0, [r7]
loc_FFF16323:
  ; XREF IN: 0xFFF16319(Code_Near_Jump)
  FFF16323  6616              mov.l   #1, r6
loc_FFF16325:
  ; XREF IN: 0xFFF16307(Code_Near_Jump), 0xFFF16314(Code_Near_Jump), 0xFFF1631F(Code_Near_Jump)
  FFF16325  EF61              mov.l   r6, r1
  FFF16327  3F6702            rtsd    #8, r6-r7

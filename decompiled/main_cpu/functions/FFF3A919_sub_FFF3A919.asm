; ============================================================================
; Function: sub_FFF3A919
; Address:  0xFFF3A919 - 0xFFF3A94D (size=52 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2A8FB (sub_FFF2A711) [Code_Near_Call]
;   <- 0xFFF39F8C (sub_FFF39F4C) [Code_Near_Call]
;   <- 0xFFF3A11B (sub_FFF3A10F) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF3A0B5 (sub_FFF3A0B5) [Code_Near_Call]
;   -> 0xFFF2509E (sub_FFF2509E) [Code_Near_Call]
; ============================================================================

sub_FFF3A919:
  ; XREF IN: 0xFFF2A8FB(Code_Near_Call), 0xFFF39F8C(Code_Near_Call), 0xFFF3A11B(Code_Near_Jump)
  FFF3A919  6080              sub     #8, sp
  FFF3A91B  710204            add     #8+var_4, sp, r2
  FFF3A91E  EF01              mov.l   sp, r1
  FFF3A920  3995F7            bsr.w   sub_FFF3A0B5  ; XREF OUT: 0xFFF3A0B5:sub_FFF3A0B5
  FFF3A923  6040              sub     #4, sp
  FFF3A925  A80A              mov.l   0Ch+var_8[sp], r2
  FFF3A927  F80401            mov.b   #1, 0Ch+var_C[sp]
  FFF3A92A  FB1298080000      mov.l   #byte_898, r1  ; XREF OUT: 0x00000898:byte_898
  FFF3A930  6614              mov.l   #1, r4
  FFF3A932  6603              mov.l   #0, r3
  FFF3A934  056AA7FE          bsr.a   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF3A938  A882              mov.l   0Ch+var_4[sp], r2
  FFF3A93A  F80401            mov.b   #1, 0Ch+var_C[sp]
  FFF3A93D  FB12A2080000      mov.l   #byte_8A2, r1  ; XREF OUT: 0x000008A2:byte_8A2
  FFF3A943  6614              mov.l   #1, r4
  FFF3A945  6603              mov.l   #0, r3
  FFF3A947  0557A7FE          bsr.a   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF3A94B  6703              rtsd    #3

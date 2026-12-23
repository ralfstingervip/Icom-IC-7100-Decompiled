; ============================================================================
; Function: sub_FFF6BC85
; Address:  0xFFF6BC85 - 0xFFF6BCC2 (size=61 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6BC07 (sub_FFF6BB9D) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF6B630 (sub_FFF6B630) [Code_Near_Call]
;   -> 0xFFF6B9D2 (sub_FFF6B9D2) [Code_Near_Call]
;   -> 0xFFF6B488 (sub_FFF6B488) [Code_Near_Call]
;   -> 0xFFF5EB40 (sub_FFF5EB40) [Code_Near_Call]
;   -> 0xFFF65FF8 (sub_FFF65FF8) [Code_Near_Call]
; ============================================================================

sub_FFF6BC85:
  ; XREF IN: 0xFFF6BC07(Code_Near_Call)
  FFF6BC85  7EA6              push.l  r6
  FFF6BC87  39A9F9            bsr.w   sub_FFF6B630  ; XREF OUT: 0xFFF6B630:sub_FFF6B630
  FFF6BC8A  EF16              mov.l   r1, r6
  FFF6BC8C  FB22A9880000      mov.l   #byte_88A9, r2  ; XREF OUT: 0x000088A9:byte_88A9
  FFF6BC92  FB1294880000      mov.l   #byte_8894, r1  ; XREF OUT: 0x00008894:byte_8894
  FFF6BC98  393AFD            bsr.w   sub_FFF6B9D2  ; XREF OUT: 0xFFF6B9D2:sub_FFF6B9D2
  FFF6BC9B  39EDF7            bsr.w   sub_FFF6B488  ; XREF OUT: 0xFFF6B488:sub_FFF6B488
  FFF6BC9E  6603              mov.l   #0, r3
  FFF6BCA0  EF62              mov.l   r6, r2
  FFF6BCA2  059E2EFF          bsr.a   sub_FFF5EB40  ; XREF OUT: 0xFFF5EB40:sub_FFF5EB40
  FFF6BCA6  6605              mov.l   #0, r5
  FFF6BCA8  7EA5              push.l  r5
  FFF6BCAA  6040              sub     #4, sp
  FFF6BCAC  F80400            mov.b   #0, 8+var_8[sp]
  FFF6BCAF  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF6BCB5  EF54              mov.l   r5, r4
  FFF6BCB7  6613              mov.l   #1, r3
  FFF6BCB9  EF62              mov.l   r6, r2
  FFF6BCBB  053DA3FF          bsr.a   sub_FFF65FF8  ; XREF OUT: 0xFFF65FF8:sub_FFF65FF8
  FFF6BCBF  3F6603            rtsd    #0Ch, r6-r6

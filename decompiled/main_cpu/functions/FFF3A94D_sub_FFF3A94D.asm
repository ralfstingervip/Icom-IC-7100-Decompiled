; ============================================================================
; Function: sub_FFF3A94D
; Address:  0xFFF3A94D - 0xFFF3A970 (size=35 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF27C2E (sub_FFF27B3C) [Code_Near_Call]
;   <- 0xFFF27C37 (sub_FFF27B3C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Jump]
; ============================================================================

sub_FFF3A94D:
  ; XREF IN: 0xFFF27C2E(Code_Near_Call), 0xFFF27C37(Code_Near_Call)
  FFF3A94D  7EA6              push.l  r6
  FFF3A94F  5B25              movu.b  r2, r5
  FFF3A951  FB2298080000      mov.l   #byte_898, r2  ; XREF OUT: 0x00000898:byte_898
  FFF3A957  63A5              mul     #0Ah, r5
  FFF3A959  4B52              add     r5, r2
  FFF3A95B  66A3              mov.l   #0Ah, r3
  FFF3A95D  EF16              mov.l   r1, r6
  FFF3A95F  7F8F              smovf
  FFF3A961  6694              mov.l   #9, r4
  FFF3A963  75432E            mov.l   #2Eh, r3 ; '.'
  FFF3A966  66A2              mov.l   #0Ah, r2
  FFF3A968  EF61              mov.l   r6, r1
  FFF3A96A  7EB6              pop     r6
  FFF3A96C  04E7D6FE          bra.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053

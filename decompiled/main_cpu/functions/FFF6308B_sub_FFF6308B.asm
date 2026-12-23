; ============================================================================
; Function: sub_FFF6308B
; Address:  0xFFF6308B - 0xFFF630B5 (size=42 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF6308B:
  FFF6308B  7EA6              push.l  r6
  FFF6308D  EF16              mov.l   r1, r6
  FFF6308F  EF12              mov.l   r1, r2
  FFF63091  FB1266170100      mov.l   #byte_11766, r1  ; XREF OUT: 0x00011766:byte_11766
  FFF63097  7543BB            mov.l   #-45h, r3
  FFF6309A  7F8F              smovf
  FFF6309C  FB4218180000      mov.l   #byte_1818, r4  ; XREF OUT: 0x00001818:byte_1818
  FFF630A2  E346              mov.l   r6, [r4]
  FFF630A4  FB42A9160100      mov.l   #byte_116A9, r4  ; XREF OUT: 0x000116A9:byte_116A9
  FFF630AA  F84403            mov.b   #3, [r4]
  FFF630AD  6681              mov.l   #8, r1
  FFF630AF  7EB6              pop     r6
  FFF630B1  049FD5F9          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650

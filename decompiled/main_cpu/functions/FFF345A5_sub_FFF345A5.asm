; ============================================================================
; Function: sub_FFF345A5
; Address:  0xFFF345A5 - 0xFFF345BC (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF53676 (sub_FFF53676) [Code_Near_Call]
; ============================================================================

sub_FFF345A5:
  ; XREF IN: 0xFFF7FC34(Data_Offset)
  FFF345A5  7EA6              push.l  r6
  FFF345A7  EF16              mov.l   r1, r6
  FFF345A9  05CDF001          bsr.a   sub_FFF53676  ; XREF OUT: 0xFFF53676:sub_FFF53676
  FFF345AD  6101              cmp     #0, r1
  FFF345AF  1D                bne.s   loc_FFF345B4  ; XREF OUT: 0xFFF345B4:loc_FFF345B4
  FFF345B0  F86400            mov.b   #0, [r6]
  FFF345B3  0C                bra.s   loc_FFF345B7  ; XREF OUT: 0xFFF345B7:loc_FFF345B7
loc_FFF345B4:
  ; XREF IN: 0xFFF345AF(Code_Near_Jump)
  FFF345B4  F86402            mov.b   #2, [r6]
loc_FFF345B7:
  ; XREF IN: 0xFFF345B3(Code_Near_Jump)
  FFF345B7  6601              mov.l   #0, r1
  FFF345B9  3F6601            rtsd    #4, r6-r6

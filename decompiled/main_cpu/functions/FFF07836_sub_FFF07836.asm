; ============================================================================
; Function: sub_FFF07836
; Address:  0xFFF07836 - 0xFFF07847 (size=17 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF08B0A (sub_FFF08AFC) [Code_Near_Call]
;   <- 0xFFF0A7CA (sub_FFF0A7C2) [Code_Near_Jump]
; ============================================================================

sub_FFF07836:
  ; XREF IN: 0xFFF08B0A(Code_Near_Call), 0xFFF0A7CA(Code_Near_Jump)
  FFF07836  5B11              movu.b  r1, r1
  FFF07838  6615              mov.l   #1, r5
  FFF0783A  6111              cmp     #1, r1
  FFF0783C  2908              blt.b   loc_FFF07844  ; XREF OUT: 0xFFF07844:loc_FFF07844
  FFF0783E  6141              cmp     #4, r1
  FFF07840  2A04              bgt.b   loc_FFF07844  ; XREF OUT: 0xFFF07844:loc_FFF07844
  FFF07842  6605              mov.l   #0, r5
loc_FFF07844:
  ; XREF IN: 0xFFF0783C(Code_Near_Jump), 0xFFF07840(Code_Near_Jump)
  FFF07844  EF51              mov.l   r5, r1
  FFF07846  02                rts

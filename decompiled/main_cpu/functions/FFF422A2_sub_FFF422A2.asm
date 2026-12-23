; ============================================================================
; Function: sub_FFF422A2
; Address:  0xFFF422A2 - 0xFFF422C0 (size=30 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF423A3 (sub_FFF423A3) [Code_Near_Call]
;   -> 0xFFF1D8BB (sub_FFF1D8BB) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF422A2:
  ; XREF IN: 0xFFF7F924(Data_Offset)
  FFF422A2  390101            bsr.w   sub_FFF423A3  ; XREF OUT: 0xFFF423A3:sub_FFF423A3
  FFF422A5  0516B6FD          bsr.a   sub_FFF1D8BB  ; XREF OUT: 0xFFF1D8BB:sub_FFF1D8BB
  FFF422A9  6101              cmp     #0, r1
  FFF422AB  2012              beq.b   loc_FFF422BD  ; XREF OUT: 0xFFF422BD:loc_FFF422BD
  FFF422AD  6602              mov.l   #0, r2
  FFF422AF  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF422B5  6614              mov.l   #1, r4
  FFF422B7  EF23              mov.l   r2, r3
  FFF422B9  0597C9FD          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF422BD:
  ; XREF IN: 0xFFF422AB(Code_Near_Jump)
  FFF422BD  6641              mov.l   #4, r1
  FFF422BF  02                rts

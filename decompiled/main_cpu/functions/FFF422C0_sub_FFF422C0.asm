; ============================================================================
; Function: sub_FFF422C0
; Address:  0xFFF422C0 - 0xFFF422E4 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF10102 (sub_FFF100DD) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF423A3 (sub_FFF423A3) [Code_Near_Call]
;   -> 0xFFF1D8BB (sub_FFF1D8BB) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
; ============================================================================

sub_FFF422C0:
  ; XREF IN: 0xFFF10102(Code_Near_Call), 0xFFF7F92C(Data_Offset)
  FFF422C0  39E300            bsr.w   sub_FFF423A3  ; XREF OUT: 0xFFF423A3:sub_FFF423A3
  FFF422C3  05F8B5FD          bsr.a   sub_FFF1D8BB  ; XREF OUT: 0xFFF1D8BB:sub_FFF1D8BB
  FFF422C7  6101              cmp     #0, r1
  FFF422C9  2012              beq.b   loc_FFF422DB  ; XREF OUT: 0xFFF422DB:loc_FFF422DB
  FFF422CB  6602              mov.l   #0, r2
  FFF422CD  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF422D3  6614              mov.l   #1, r4
  FFF422D5  EF23              mov.l   r2, r3
  FFF422D7  0579C9FD          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF422DB:
  ; XREF IN: 0xFFF422C9(Code_Near_Jump)
  FFF422DB  6621              mov.l   #2, r1
  FFF422DD  05F338FC          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF422E1  6601              mov.l   #0, r1
  FFF422E3  02                rts

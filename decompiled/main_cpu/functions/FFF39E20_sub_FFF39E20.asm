; ============================================================================
; Function: sub_FFF39E20
; Address:  0xFFF39E20 - 0xFFF39E33 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF39E20:
  ; XREF IN: 0xFFF7F4BC(Data_Offset)
  FFF39E20  6602              mov.l   #0, r2
  FFF39E22  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF39E28  6614              mov.l   #1, r4
  FFF39E2A  EF23              mov.l   r2, r3
  FFF39E2C  05244EFE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF39E30  6621              mov.l   #2, r1
  FFF39E32  02                rts

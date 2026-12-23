; ============================================================================
; Function: sub_FFF05B87
; Address:  0xFFF05B87 - 0xFFF05B8D (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0589B (sub_FFF0589B) [Code_Near_Call]
; ============================================================================

sub_FFF05B87:
  ; XREF IN: 0xFFF7F684(Data_Offset)
  FFF05B87  3914FD            bsr.w   sub_FFF0589B  ; XREF OUT: 0xFFF0589B:sub_FFF0589B
  FFF05B8A  6621              mov.l   #2, r1
  FFF05B8C  02                rts

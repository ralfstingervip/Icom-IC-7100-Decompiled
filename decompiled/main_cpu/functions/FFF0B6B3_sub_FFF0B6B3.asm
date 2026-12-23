; ============================================================================
; Function: sub_FFF0B6B3
; Address:  0xFFF0B6B3 - 0xFFF0B6C2 (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF09FD2 (sub_FFF09FD2) [Code_Near_Call]
; ============================================================================

sub_FFF0B6B3:
  ; XREF IN: 0xFFF7DC58(Data_Offset)
  FFF0B6B3  7EA6              push.l  r6
  FFF0B6B5  EF16              mov.l   r1, r6
  FFF0B6B7  391BE9            bsr.w   sub_FFF09FD2  ; XREF OUT: 0xFFF09FD2:sub_FFF09FD2
  FFF0B6BA  C361              mov.b   r1, [r6]
  FFF0B6BC  716101            add     #1, r6, r1
  FFF0B6BF  3F6601            rtsd    #4, r6-r6

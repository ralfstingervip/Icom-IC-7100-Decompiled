; ============================================================================
; Function: sub_FFF39CF7
; Address:  0xFFF39CF7 - 0xFFF39D11 (size=26 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF372A8 (sub_FFF372A8) [Code_Near_Call]
; ============================================================================

sub_FFF39CF7:
  ; XREF IN: 0xFFF39C4F(Data_Offset)
  FFF39CF7  7EA6              push.l  r6
  FFF39CF9  FB2EFFFF00        mov.l   #byte_FFFF, r2  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF39CFE  754110            mov.l   #10h, r1
  FFF39D01  05A7D5FF          bsr.a   sub_FFF372A8  ; XREF OUT: 0xFFF372A8:sub_FFF372A8
  FFF39D05  6646              mov.l   #4, r6
  FFF39D07  6111              cmp     #1, r1
  FFF39D09  1B                bne.s   loc_FFF39D0C  ; XREF OUT: 0xFFF39D0C:loc_FFF39D0C
  FFF39D0A  6626              mov.l   #2, r6
loc_FFF39D0C:
  ; XREF IN: 0xFFF39D09(Code_Near_Jump)
  FFF39D0C  EF61              mov.l   r6, r1
  FFF39D0E  3F6601            rtsd    #4, r6-r6

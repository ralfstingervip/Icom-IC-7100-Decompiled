; ============================================================================
; Function: sub_FFF22FD9
; Address:  0xFFF22FD9 - 0xFFF22FEC (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22FD9:
  ; XREF IN: 0xFFF22FC6(Data_Offset)
  FFF22FD9  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF22FDF  F15F2F            bclr    #7, 2Fh[r5].b
  FFF22FE2  754112            mov.l   #12h, r1
  FFF22FE5  05089101          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22FE9  6601              mov.l   #0, r1
  FFF22FEB  02                rts

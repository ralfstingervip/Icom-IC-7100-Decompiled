; ============================================================================
; Function: sub_FFF232F3
; Address:  0xFFF232F3 - 0xFFF232FD (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF232F3:
  ; XREF IN: 0xFFF2327A(Data_Offset), 0xFFF2329C(Data_Offset)
  FFF232F3  754127            mov.l   #27h, r1 ; '''
  FFF232F6  05F78D01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF232FA  6641              mov.l   #4, r1
  FFF232FC  02                rts

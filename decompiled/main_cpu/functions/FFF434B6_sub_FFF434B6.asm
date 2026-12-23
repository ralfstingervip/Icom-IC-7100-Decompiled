; ============================================================================
; Function: sub_FFF434B6
; Address:  0xFFF434B6 - 0xFFF434CD (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF109F5 (sub_FFF107BA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF185E6 (sub_FFF185E6) [Code_Near_Call]
; ============================================================================

sub_FFF434B6:
  ; XREF IN: 0xFFF109F5(Code_Near_Call), 0xFFF0850C(Data_Offset)
  FFF434B6  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF434BC  80D1              mov.b   r1, 2[r5]
  FFF434BE  5B11              movu.b  r1, r1
  FFF434C0  052651FD          bsr.a   sub_FFF185E6  ; XREF OUT: 0xFFF185E6:sub_FFF185E6
  FFF434C4  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF434CA  F056              bset    #6, [r5].b
  FFF434CC  02                rts

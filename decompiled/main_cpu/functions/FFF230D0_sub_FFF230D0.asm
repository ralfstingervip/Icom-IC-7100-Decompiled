; ============================================================================
; Function: sub_FFF230D0
; Address:  0xFFF230D0 - 0xFFF230E3 (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF230D0:
  ; XREF IN: 0xFFF230B9(Data_Offset)
  FFF230D0  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF230D6  F15E40            bclr    #6, 40h[r5].b
  FFF230D9  754114            mov.l   #14h, r1
  FFF230DC  05119001          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF230E0  6601              mov.l   #0, r1
  FFF230E2  02                rts

; ============================================================================
; Function: sub_FFF422E4
; Address:  0xFFF422E4 - 0xFFF422FF (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C8BE (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF422E4:
  ; XREF IN: 0xFFF1C8BE(Code_Near_Call)
  FFF422E4  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF422EA  F14A32            bclr    #2, 32h[r4].b
  FFF422ED  594532            movu.b  32h[r4], r5
  FFF422F0  F9443300          mov.b   #0, 33h[r4]
  FFF422F4  7625FC00          and     #0FCh, r5
  FFF422F8  C74532            mov.b   r5, 32h[r4]
  FFF422FB  F14331            bset    #3, 31h[r4].b
  FFF422FE  02                rts

; ============================================================================
; Function: sub_FFF39F0D
; Address:  0xFFF39F0D - 0xFFF39F4C (size=63 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C8B6 (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF39F0D:
  ; XREF IN: 0xFFF1C8B6(Code_Near_Call)
  FFF39F0D  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39F13  F13F32            bclr    #7, 32h[r3].b
  FFF39F16  593532            movu.b  32h[r3], r5
  FFF39F19  FB2204C10000      mov.l   #byte_C104, r2  ; XREF OUT: 0x0000C104:byte_C104
  FFF39F1F  76258700          and     #87h, r5
  FFF39F23  C73532            mov.b   r5, 32h[r3]
  FFF39F26  593531            movu.b  31h[r3], r5
  FFF39F29  712403            add     #3, r2, r4
  FFF39F2C  75251F            and     #1Fh, r5
  FFF39F2F  7855              bset    #5, r5
  FFF39F31  C73531            mov.b   r5, 31h[r3]
  FFF39F34  F13431            bset    #4, 31h[r3].b
  FFF39F37  593531            movu.b  31h[r3], r5
  FFF39F3A  F8290102          mov.w   #201h, [r2]
  FFF39F3E  7625F900          and     #0F9h, r5
  FFF39F42  C73531            mov.b   r5, 31h[r3]
  FFF39F45  F84600            mov.l   #0, [r4]
  FFF39F48  3C2201            mov.b   #1, 2[r2]
  FFF39F4B  02                rts

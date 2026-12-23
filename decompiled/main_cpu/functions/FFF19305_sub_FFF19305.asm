; ============================================================================
; Function: sub_FFF19305
; Address:  0xFFF19305 - 0xFFF1932F (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1935F (sub_FFF19352) [Code_Near_Call]
; ============================================================================

sub_FFF19305:
  ; XREF IN: 0xFFF1935F(Code_Near_Call)
  FFF19305  FB32E8D50000      mov.l   #byte_D5E8, r3  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF1930B  5835              movu.b  [r3], r5
  FFF1930D  FB42DE73F8FF      mov.l   #unk_FFF873DE, r4  ; XREF OUT: 0xFFF873DE:unk_FFF873DE
  FFF19313  6C45              shll    #4, r5
  FFF19315  FEC545            movu.b  [r5, r4], r5
  FFF19318  FB220C2D0000      mov.l   #byte_2D0C, r2  ; XREF OUT: 0x00002D0C:byte_2D0C
  FFF1931E  6C15              shll    #1, r5
  FFF19320  4B52              add     r5, r2
  FFF19322  FB52222D0000      mov.l   #byte_2D22, r5  ; XREF OUT: 0x00002D22:byte_2D22
  FFF19328  D12505            mov.w   0Ah[r2], [r5]
  FFF1932B  D42501            mov.w   [r2], 2[r5]
  FFF1932E  02                rts

; ============================================================================
; Function: sub_FFF2769F
; Address:  0xFFF2769F - 0xFFF276C4 (size=37 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0E4BE (sub_FFF0E4BE) [Code_Near_Call]
; ============================================================================

sub_FFF2769F:
  ; XREF IN: 0xFFF8477C(Data_Offset)
  FFF2769F  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF276A5  5855              movu.b  [r5], r5
  FFF276A7  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF276AD  751524            mul     #24h, r5 ; '$'
  FFF276B0  4B54              add     r5, r4
  FFF276B2  B141              movu.b  4[r4], r1
  FFF276B4  64F1              and     #0Fh, r1
  FFF276B6  05086EFE          bsr.a   sub_FFF0E4BE  ; XREF OUT: 0xFFF0E4BE:sub_FFF0E4BE
  FFF276BA  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF276C0  C751B2            mov.b   r1, 0B2h[r5]
  FFF276C3  02                rts

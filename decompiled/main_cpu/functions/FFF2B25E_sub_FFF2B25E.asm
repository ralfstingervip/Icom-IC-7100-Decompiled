; ============================================================================
; Function: sub_FFF2B25E
; Address:  0xFFF2B25E - 0xFFF2B285 (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF08992 (sub_FFF0894A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF299C5 (sub_FFF299C5) [Code_Near_Call]
;   -> 0xFFF2B1FC (sub_FFF2B1FC) [Code_Near_Call]
; ============================================================================

sub_FFF2B25E:
  ; XREF IN: 0xFFF08992(Code_Near_Call)
  FFF2B25E  6E67              pushm   r6-r7
  FFF2B260  EF17              mov.l   r1, r7
  FFF2B262  FB121FAF0000      mov.l   #byte_AF1F, r1  ; XREF OUT: 0x0000AF1F:byte_AF1F
  FFF2B268  EF26              mov.l   r2, r6
  FFF2B26A  055BE7FF          bsr.a   sub_FFF299C5  ; XREF OUT: 0xFFF299C5:sub_FFF299C5
  FFF2B26E  6040              sub     #4, sp
  FFF2B270  F80400            mov.b   #0, 4+var_4[sp]
  FFF2B273  FB321FAF0000      mov.l   #byte_AF1F, r3  ; XREF OUT: 0x0000AF1F:byte_AF1F
  FFF2B279  6614              mov.l   #1, r4
  FFF2B27B  5B71              movu.b  r7, r1
  FFF2B27D  5B62              movu.b  r6, r2
  FFF2B27F  397DFF            bsr.w   sub_FFF2B1FC  ; XREF OUT: 0xFFF2B1FC:sub_FFF2B1FC
  FFF2B282  3F6703            rtsd    #0Ch, r6-r7

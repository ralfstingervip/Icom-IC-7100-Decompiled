; ============================================================================
; Function: sub_FFF2AF57
; Address:  0xFFF2AF57 - 0xFFF2AF64 (size=13 bytes, chunks=1)
; Callers (12):
;   <- 0xFFF05540 (sub_FFF0551D) [Code_Near_Call]
;   <- 0xFFF0554D (sub_FFF0551D) [Code_Near_Call]
;   <- 0xFFF225E6 (sub_FFF223EC) [Code_Near_Call]
;   <- 0xFFF253EA (sub_FFF253DE) [Code_Near_Call]
;   <- 0xFFF2A9EA (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF2AAF2 (sub_FFF2AAC9) [Code_Near_Call]
;   <- 0xFFF2AB38 (sub_FFF2AB29) [Code_Near_Call]
;   <- 0xFFF2AE42 (sub_FFF2ADFE) [Code_Near_Call]
;   <- 0xFFF2E076 (sub_FFF37AED) [Code_Near_Call]
;   <- 0xFFF36D02 (sub_FFF36CD9) [Code_Near_Call]
;   <- 0xFFF3A6A2 (sub_FFF3A690) [Code_Near_Call]
;   <- 0xFFF3A6FB (sub_FFF3A690) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2AF36 (sub_FFF2AF36) [Code_Near_Jump]
; ============================================================================

sub_FFF2AF57:
  ; XREF IN: 0xFFF05540(Code_Near_Call), 0xFFF0554D(Code_Near_Call), 0xFFF225E6(Code_Near_Call), 0xFFF253EA(Code_Near_Call), 0xFFF2A9EA(Code_Near_Call), 0xFFF2AAF2(Code_Near_Call), 0xFFF2AB38(Code_Near_Call), 0xFFF2AE42(Code_Near_Call), ... (+4)
  FFF2AF57  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AF5D  5B12              movu.b  r1, r2
  FFF2AF5F  59514C            movu.b  4Ch[r5], r1
  FFF2AF62  2ED4              bra.b   sub_FFF2AF36  ; XREF OUT: 0xFFF2AF36:sub_FFF2AF36

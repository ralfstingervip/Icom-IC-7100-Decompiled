; ============================================================================
; Function: sub_FFF6872F
; Address:  0xFFF6872F - 0xFFF68738 (size=9 bytes, chunks=1)
; Callers (15):
;   <- 0xFFF12FFD (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF13031 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF130F3 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF18510 (sub_FFF18461) [Code_Near_Call]
;   <- 0xFFF18DBA (sub_FFF18D60) [Code_Near_Call]
;   <- 0xFFF446A6 (sub_FFF44688) [Code_Near_Call]
;   <- 0xFFF446DC (sub_FFF44688) [Code_Near_Call]
;   <- 0xFFF6AA30 (sub_FFF6AA19) [Code_Near_Call]
;   <- 0xFFF6AA61 (sub_FFF6AA4A) [Code_Near_Call]
;   <- 0xFFF6AA99 (sub_FFF6AA7B) [Code_Near_Call]
;   <- 0xFFF6AADC (sub_FFF6AABE) [Code_Near_Call]
;   <- 0xFFF6ACFE (sub_FFF6ACDE) [Code_Near_Call]
;   <- 0xFFF6AD3F (sub_FFF6AD1F) [Code_Near_Call]
;   <- 0xFFF6AD88 (sub_FFF6AD60) [Code_Near_Call]
;   <- 0xFFF6ADD8 (sub_FFF6ADB0) [Code_Near_Call]
; ============================================================================

sub_FFF6872F:
  ; XREF IN: 0xFFF12FFD(Code_Near_Call), 0xFFF13031(Code_Near_Call), 0xFFF130F3(Code_Near_Call), 0xFFF18510(Code_Near_Call), 0xFFF18DBA(Code_Near_Call), 0xFFF446A6(Code_Near_Call), 0xFFF446DC(Code_Near_Call), 0xFFF6AA30(Code_Near_Call), ... (+7)
  FFF6872F  FB42441C0100      mov.l   #byte_11C44, r4  ; XREF OUT: 0x00011C44:byte_11C44
  FFF68735  5841              movu.b  [r4], r1
  FFF68737  02                rts

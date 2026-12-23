; ============================================================================
; Function: sub_FFF445EC
; Address:  0xFFF445EC - 0xFFF445F8 (size=12 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF44661 (sub_FFF44643) [Code_Near_Call]
;   <- 0xFFF44707 (sub_FFF44688) [Code_Near_Call]
;   <- 0xFFF5357D (sub_FFF53559) [Code_Near_Call]
; ============================================================================

sub_FFF445EC:
  ; XREF IN: 0xFFF44661(Code_Near_Call), 0xFFF44707(Code_Near_Call), 0xFFF5357D(Code_Near_Call)
  FFF445EC  FB527FDB0000      mov.l   #byte_DB7F, r5  ; XREF OUT: 0x0000DB7F:byte_DB7F
  FFF445F2  7C01              btst    #0, r1
  FFF445F4  FCF452            bmgeu   #5, [r5].b
  FFF445F7  02                rts

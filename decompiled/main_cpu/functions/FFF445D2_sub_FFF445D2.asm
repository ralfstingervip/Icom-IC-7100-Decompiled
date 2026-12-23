; ============================================================================
; Function: sub_FFF445D2
; Address:  0xFFF445D2 - 0xFFF445DE (size=12 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4463E (sub_FFF4463C) [Code_Near_Call]
;   <- 0xFFF4465C (sub_FFF44643) [Code_Near_Call]
;   <- 0xFFF446F2 (sub_FFF44688) [Code_Near_Call]
;   <- 0xFFF44702 (sub_FFF44688) [Code_Near_Call]
; ============================================================================

sub_FFF445D2:
  ; XREF IN: 0xFFF4463E(Code_Near_Call), 0xFFF4465C(Code_Near_Call), 0xFFF446F2(Code_Near_Call), 0xFFF44702(Code_Near_Call)
  FFF445D2  FB527FDB0000      mov.l   #byte_DB7F, r5  ; XREF OUT: 0x0000DB7F:byte_DB7F
  FFF445D8  7C01              btst    #0, r1
  FFF445DA  FCF852            bmgeu   #6, [r5].b
  FFF445DD  02                rts

; ============================================================================
; Function: sub_FFF702E6
; Address:  0xFFF702E6 - 0xFFF702F8 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF71146 (sub_FFF71111) [Code_Near_Call]
; ============================================================================

sub_FFF702E6:
  ; XREF IN: 0xFFF71146(Code_Near_Call)
  FFF702E6  EF14              mov.l   r1, r4
  FFF702E8  09                bra.s   loc_FFF702F1  ; XREF OUT: 0xFFF702F1:loc_FFF702F1
loc_FFF702E9:
  ; XREF IN: 0xFFF702F5(Code_Near_Jump)
  FFF702E9  FD2825            mov.b   [r2+], r5
  FFF702EC  6013              sub     #1, r3
  FFF702EE  FD2045            mov.b   r5, [r4+]
loc_FFF702F1:
  ; XREF IN: 0xFFF702E8(Code_Near_Jump)
  FFF702F1  5F33              movu.w  r3, r3
  FFF702F3  6103              cmp     #0, r3
  FFF702F5  2AF4              bgt.b   loc_FFF702E9  ; XREF OUT: 0xFFF702E9:loc_FFF702E9
  FFF702F7  02                rts

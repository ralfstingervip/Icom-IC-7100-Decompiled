; ============================================================================
; Function: sub_FFF44E04
; Address:  0xFFF44E04 - 0xFFF44E23 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4ED1E (sub_FFF4ECED) [Code_Near_Call]
; ============================================================================

sub_FFF44E04:
  ; XREF IN: 0xFFF4ED1E(Code_Near_Call)
  FFF44E04  FB4265DC0000      mov.l   #byte_DC65, r4  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF44E0A  F443              btst    #3, [r4].b
  FFF44E0C  FCDB52            scgeu.l r5
  FFF44E0F  5B11              movu.b  r1, r1
  FFF44E11  4715              cmp     r1, r5
  FFF44E13  200F              beq.b   loc_FFF44E22  ; XREF OUT: 0xFFF44E22:loc_FFF44E22
  FFF44E15  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44E1B  F056              bset    #6, [r5].b
  FFF44E1D  7C01              btst    #0, r1
  FFF44E1F  FCEC42            bmgeu   #3, [r4].b
loc_FFF44E22:
  ; XREF IN: 0xFFF44E13(Code_Near_Jump)
  FFF44E22  02                rts

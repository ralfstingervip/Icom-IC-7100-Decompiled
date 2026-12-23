; ============================================================================
; Function: sub_FFF053C3
; Address:  0xFFF053C3 - 0xFFF053E5 (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF42666 (sub_FFF4265D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF04CD1 (sub_FFF04CD1) [Code_Near_Call]
; ============================================================================

sub_FFF053C3:
  ; XREF IN: 0xFFF42666(Code_Near_Call)
  FFF053C3  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF053C9  F456              btst    #6, [r5].b
  FFF053CB  2019              beq.b   loc_FFF053E4  ; XREF OUT: 0xFFF053E4:loc_FFF053E4
  FFF053CD  FB4213890000      mov.l   #byte_8913, r4  ; XREF OUT: 0x00008913:byte_8913
  FFF053D3  F84400            mov.b   #0, [r4]
  FFF053D6  F05E              bclr    #6, [r5].b
  FFF053D8  05F9F8FF          bsr.a   sub_FFF04CD1  ; XREF OUT: 0xFFF04CD1:sub_FFF04CD1
  FFF053DC  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF053E2  F055              bset    #5, [r5].b
loc_FFF053E4:
  ; XREF IN: 0xFFF053CB(Code_Near_Jump)
  FFF053E4  02                rts

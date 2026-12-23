; ============================================================================
; Function: sub_FFF4EDBF
; Address:  0xFFF4EDBF - 0xFFF4EDE1 (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4ECC5 (sub_FFF4EBC0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF44DE5 (sub_FFF44DE5) [Code_Near_Call]
; ============================================================================

sub_FFF4EDBF:
  ; XREF IN: 0xFFF4ECC5(Code_Near_Call)
  FFF4EDBF  FB52E5E60000      mov.l   #byte_E6E5, r5  ; XREF OUT: 0x0000E6E5:byte_E6E5
  FFF4EDC5  F456              btst    #6, [r5].b
  FFF4EDC7  2019              beq.b   loc_FFF4EDE0  ; XREF OUT: 0xFFF4EDE0:loc_FFF4EDE0
  FFF4EDC9  FB42E1E90000      mov.l   #byte_E9E1, r4  ; XREF OUT: 0x0000E9E1:byte_E9E1
  FFF4EDCF  F445              btst    #5, [r4].b
  FFF4EDD1  FCDB12            scgeu.l r1
  FFF4EDD4  051160FF          bsr.a   sub_FFF44DE5  ; XREF OUT: 0xFFF44DE5:sub_FFF44DE5
  FFF4EDD8  FB52E5E60000      mov.l   #byte_E6E5, r5  ; XREF OUT: 0x0000E6E5:byte_E6E5
  FFF4EDDE  F05E              bclr    #6, [r5].b
loc_FFF4EDE0:
  ; XREF IN: 0xFFF4EDC7(Code_Near_Jump)
  FFF4EDE0  02                rts

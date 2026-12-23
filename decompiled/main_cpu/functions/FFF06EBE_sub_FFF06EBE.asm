; ============================================================================
; Function: sub_FFF06EBE
; Address:  0xFFF06EBE - 0xFFF06ECA (size=12 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF36C59 (sub_FFF36C36) [Code_Near_Call]
;   <- 0xFFF36C62 (sub_FFF36C36) [Code_Near_Call]
;   <- 0xFFF36D32 (sub_FFF36D10) [Code_Near_Call]
;   <- 0xFFF36D3B (sub_FFF36D10) [Code_Near_Call]
; ============================================================================

sub_FFF06EBE:
  ; XREF IN: 0xFFF36C59(Code_Near_Call), 0xFFF36C62(Code_Near_Call), 0xFFF36D32(Code_Near_Call), 0xFFF36D3B(Code_Near_Call)
  FFF06EBE  FB52BF8A0000      mov.l   #byte_8ABF, r5  ; XREF OUT: 0x00008ABF:byte_8ABF
  FFF06EC4  7C01              btst    #0, r1
  FFF06EC6  FCFC52            bmgeu   #7, [r5].b
  FFF06EC9  02                rts

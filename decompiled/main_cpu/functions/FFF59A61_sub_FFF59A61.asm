; ============================================================================
; Function: sub_FFF59A61
; Address:  0xFFF59A61 - 0xFFF59A68 (size=7 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5234B (sub_FFF52343) [Code_Near_Call]
;   <- 0xFFF523BA (sub_FFF523B2) [Code_Near_Call]
; ============================================================================

sub_FFF59A61:
  ; XREF IN: 0xFFF5234B(Code_Near_Call), 0xFFF523BA(Code_Near_Call)
  FFF59A61  FB12764A0000      mov.l   #byte_4A76, r1  ; XREF OUT: 0x00004A76:byte_4A76
  FFF59A67  02                rts

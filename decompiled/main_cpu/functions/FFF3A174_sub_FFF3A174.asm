; ============================================================================
; Function: sub_FFF3A174
; Address:  0xFFF3A174 - 0xFFF3A18B (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3A135 (sub_FFF3A11E) [Code_Near_Call]
; ============================================================================

sub_FFF3A174:
  ; XREF IN: 0xFFF3A135(Code_Near_Call)
  FFF3A174  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A17A  594531            movu.b  31h[r4], r5
  FFF3A17D  FB32B45EF8FF      mov.l   #unk_FFF85EB4, r3  ; XREF OUT: 0xFFF85EB4:unk_FFF85EB4
  FFF3A183  6855              shlr    #5, r5
  FFF3A185  5B55              movu.b  r5, r5
  FFF3A187  FE6531            mov.l   [r5, r3], r1
  FFF3A18A  02                rts

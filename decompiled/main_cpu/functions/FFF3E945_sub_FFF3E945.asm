; ============================================================================
; Function: sub_FFF3E945
; Address:  0xFFF3E945 - 0xFFF3E959 (size=20 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF06ECA (sub_FFF06ECA) [Code_Near_Call]
;   <- 0xFFF06F11 (sub_FFF06F11) [Code_Near_Call]
;   <- 0xFFF3D9C6 (sub_FFF3D9C6) [Code_Near_Call]
; ============================================================================

sub_FFF3E945:
  ; XREF IN: 0xFFF06ECA(Code_Near_Call), 0xFFF06F11(Code_Near_Call), 0xFFF3D9C6(Code_Near_Call)
  FFF3E945  FB52AED50000      mov.l   #byte_D5AE, r5  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF3E94B  5854              movu.b  [r5], r4
  FFF3E94D  FB32ADD50000      mov.l   #byte_D5AD, r3  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF3E953  4434              cmp     [r3], r4
  FFF3E955  FCDB10            sceq.l  r1
  FFF3E958  02                rts

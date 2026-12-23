; ============================================================================
; Function: sub_FFF3D0DB
; Address:  0xFFF3D0DB - 0xFFF3D0EF (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BB76 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF3D0DB:
  ; XREF IN: 0xFFF1BB76(Code_Near_Call)
  FFF3D0DB  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF3D0E1  F55002            btst    #0, 2[r5].b
  FFF3D0E4  1A                bne.s   loc_FFF3D0EE  ; XREF OUT: 0xFFF3D0EE:loc_FFF3D0EE
  FFF3D0E5  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3D0EB  3CC300            mov.b   #0, 13h[r4]
loc_FFF3D0EE:
  ; XREF IN: 0xFFF3D0E4(Code_Near_Jump)
  FFF3D0EE  02                rts

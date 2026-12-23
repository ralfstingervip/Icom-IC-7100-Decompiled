; ============================================================================
; Function: sub_FFF4A606
; Address:  0xFFF4A606 - 0xFFF4A613 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6EE17 (sub_FFF6ED05) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4A5D5 (sub_FFF4A5D5) [Code_Near_Call]
; ============================================================================

sub_FFF4A606:
  ; XREF IN: 0xFFF6EE17(Code_Near_Call)
  FFF4A606  39CFFF            bsr.w   sub_FFF4A5D5  ; XREF OUT: 0xFFF4A5D5:sub_FFF4A5D5
  FFF4A609  FB42B40C0000      mov.l   #byte_CB4, r4  ; XREF OUT: 0x00000CB4:byte_CB4
  FFF4A60F  F84401            mov.b   #1, [r4]
  FFF4A612  02                rts

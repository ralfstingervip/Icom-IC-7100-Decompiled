; ============================================================================
; Function: sub_FFF29C7C
; Address:  0xFFF29C7C - 0xFFF29C9F (size=35 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0DBC8 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E120 (sub_FFF0C94B) [Code_Near_Call]
; ============================================================================

sub_FFF29C7C:
  ; XREF IN: 0xFFF0DBC8(Code_Near_Call), 0xFFF0E120(Code_Near_Call)
  FFF29C7C  3E1100            mov.l   #0, 4[r1]
  FFF29C7F  F81600            mov.l   #0, [r1]
  FFF29C82  F9120201234567    mov.l   #67452301h, 8[r1]
  FFF29C89  F9120389ABCDEF    mov.l   #-10325477h, 0Ch[r1]
  FFF29C90  F91204FEDCBA98    mov.l   #-67452302h, 10h[r1]
  FFF29C97  F9120576543210    mov.l   #10325476h, 14h[r1]
  FFF29C9E  02                rts

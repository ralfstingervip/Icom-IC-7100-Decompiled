; ============================================================================
; Function: sub_FFF5537F
; Address:  0xFFF5537F - 0xFFF553A7 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3BA03 (sub_FFF3BA03) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF55329 (sub_FFF55329) [Code_Near_Call]
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF5537F:
  ; XREF IN: 0xFFF3BA03(Code_Near_Jump)
  FFF5537F  39AAFF            bsr.w   sub_FFF55329  ; XREF OUT: 0xFFF55329:sub_FFF55329
  FFF55382  FB524F53F5FF      mov.l   #sub_FFF5534F, r5  ; XREF OUT: 0xFFF5534F:sub_FFF5534F
  FFF55388  7EA5              push.l  r5
  FFF5538A  6040              sub     #4, sp
  FFF5538C  FB3220F20000      mov.l   #byte_F220, r3  ; XREF OUT: 0x0000F220:byte_F220
  FFF55392  6C41              shll    #4, r1
  FFF55394  F80400            mov.b   #0, 8+var_8[sp]
  FFF55397  4B13              add     r1, r3
  FFF55399  754410            mov.l   #10h, r4
  FFF5539C  6602              mov.l   #0, r2
  FFF5539E  754116            mov.l   #16h, r1
  FFF553A1  057602FC          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF553A5  6702              rtsd    #2

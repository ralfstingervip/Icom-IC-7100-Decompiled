; ============================================================================
; Function: sub_FFF0D4BC
; Address:  0xFFF0D4BC - 0xFFF0D4C2 (size=53 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF0D54C (sub_FFF0D4F9) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF0E540 (sub_FFF0E540) [Code_Near_Call]
;   -> 0xFFF0E46C (sub_FFF0E46C) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF0D4BC..0xFFF0D4C2 ---
sub_FFF0D4BC:
  ; XREF IN: 0xFFF0D54C(Code_Near_Call)
  FFF0D4BC  5B11              movu.b  r1, r1
  FFF0D4BE  04532803          bra.a   loc_FFF3FD11  ; XREF OUT: 0xFFF3FD11:loc_FFF3FD11
; --- Chunk 0xFFF3FD11..0xFFF3FD40 ---
loc_FFF3FD11:
  ; XREF IN: 0xFFF0D4BE(Code_Near_Jump)
  FFF3FD11  7EA6              push.l  r6
  FFF3FD13  6040              sub     #4, sp
  FFF3FD15  EF16              mov.l   r1, r6
  FFF3FD17  6601              mov.l   #0, r1
  FFF3FD19  73110CDB01        add     #1DB0Ch, r1, r1
  FFF3FD1E  EF02              mov.l   sp, r2
  FFF3FD20  6001              sub     #0, r1
  FFF3FD22  6643              mov.l   #4, r3
  FFF3FD24  058A78FD          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF3FD28  EC01              mov.l   8+var_8[sp], r1
  FFF3FD2A  6101              cmp     #0, r1
  FFF3FD2C  200F              beq.b   loc_FFF3FD3B  ; XREF OUT: 0xFFF3FD3B:loc_FFF3FD3B
  FFF3FD2E  0512E8FC          bsr.a   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF3FD32  7C71              btst    #7, r1
  FFF3FD34  17                beq.s   loc_FFF3FD3B  ; XREF OUT: 0xFFF3FD3B:loc_FFF3FD3B
  FFF3FD35  6611              mov.l   #1, r1
  FFF3FD37  0535E7FC          bsr.a   sub_FFF0E46C  ; XREF OUT: 0xFFF0E46C:sub_FFF0E46C
loc_FFF3FD3B:
  ; XREF IN: 0xFFF3FD2C(Code_Near_Jump), 0xFFF3FD34(Code_Near_Jump)
  FFF3FD3B  5B61              movu.b  r6, r1
  FFF3FD3D  3F6602            rtsd    #8, r6-r6

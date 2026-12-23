; ============================================================================
; Function: sub_FFF5592B
; Address:  0xFFF5592B - 0xFFF55953 (size=40 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1E6BD (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E6EC (sub_FFF1E125) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5589B (sub_FFF5589B) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF5592B:
  ; XREF IN: 0xFFF1E6BD(Code_Near_Call), 0xFFF1E6EC(Code_Near_Call)
  FFF5592B  7EA6              push.l  r6
  FFF5592D  396EFF            bsr.w   sub_FFF5589B  ; XREF OUT: 0xFFF5589B:sub_FFF5589B
  FFF55930  6606              mov.l   #0, r6
  FFF55932  6151              cmp     #5, r1
  FFF55934  291A              blt.b   loc_FFF5594E  ; XREF OUT: 0xFFF5594E:loc_FFF5594E
  FFF55936  FB22EBF10000      mov.l   #byte_F1EB, r2  ; XREF OUT: 0x0000F1EB:byte_F1EB
  FFF5593C  FB1282F20000      mov.l   #byte_F282, r1  ; XREF OUT: 0x0000F282:byte_F282
  FFF55942  75431F            mov.l   #1Fh, r3
  FFF55945  05B65C02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF55949  6101              cmp     #0, r1
  FFF5594B  13                beq.s   loc_FFF5594E  ; XREF OUT: 0xFFF5594E:loc_FFF5594E
  FFF5594C  6616              mov.l   #1, r6
loc_FFF5594E:
  ; XREF IN: 0xFFF55934(Code_Near_Jump), 0xFFF5594B(Code_Near_Jump)
  FFF5594E  EF61              mov.l   r6, r1
  FFF55950  3F6601            rtsd    #4, r6-r6

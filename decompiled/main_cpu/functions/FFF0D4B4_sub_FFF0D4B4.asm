; ============================================================================
; Function: sub_FFF0D4B4
; Address:  0xFFF0D4B4 - 0xFFF0D4BC (size=87 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF0D56E (sub_FFF0D4F9) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF29570 (sub_FFF29570) [Code_Near_Call]
;   -> 0xFFF29536 (sub_FFF29536) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF0D4B4..0xFFF0D4BC ---
sub_FFF0D4B4:
  ; XREF IN: 0xFFF0D56E(Code_Near_Call)
  FFF0D4B4  5B11              movu.b  r1, r1
  FFF0D4B6  5B22              movu.b  r2, r2
  FFF0D4B8  040A2803          bra.a   loc_FFF3FCC2  ; XREF OUT: 0xFFF3FCC2:loc_FFF3FCC2
; --- Chunk 0xFFF3FCC2..0xFFF3FD11 ---
loc_FFF3FCC2:
  ; XREF IN: 0xFFF0D4B8(Code_Near_Jump)
  FFF3FCC2  6E67              pushm   r6-r7
  FFF3FCC4  660F              mov.l   #0, r15
  FFF3FCC6  EF16              mov.l   r1, r6
  FFF3FCC8  73F1F1CB01        add     #1CBF1h, r15, r1
  FFF3FCCD  EF27              mov.l   r2, r7
  FFF3FCCF  FB22C0C10000      mov.l   #byte_C1C0, r2  ; XREF OUT: 0x0000C1C0:byte_C1C0
  FFF3FCD5  43F1              sub     r15, r1
  FFF3FCD7  7543F0            mov.l   #-10h, r3
  FFF3FCDA  05D478FD          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF3FCDE  059298FE          bsr.a   sub_FFF29570  ; XREF OUT: 0xFFF29570:sub_FFF29570
  FFF3FCE2  6101              cmp     #0, r1
  FFF3FCE4  2028              beq.b   loc_FFF3FD0C  ; XREF OUT: 0xFFF3FD0C:loc_FFF3FD0C
  FFF3FCE6  5B77              movu.b  r7, r7
  FFF3FCE8  6606              mov.l   #0, r6
  FFF3FCEA  6107              cmp     #0, r7
  FFF3FCEC  2120              bne.b   loc_FFF3FD0C  ; XREF OUT: 0xFFF3FD0C:loc_FFF3FD0C
  FFF3FCEE  6601              mov.l   #0, r1
  FFF3FCF0  054698FE          bsr.a   sub_FFF29536  ; XREF OUT: 0xFFF29536:sub_FFF29536
  FFF3FCF4  6605              mov.l   #0, r5
  FFF3FCF6  7351F1CB01        add     #1CBF1h, r5, r1
  FFF3FCFB  FB22C0C10000      mov.l   #byte_C1C0, r2  ; XREF OUT: 0x0000C1C0:byte_C1C0
  FFF3FD01  4351              sub     r5, r1
  FFF3FD03  7543F0            mov.l   #-10h, r3
  FFF3FD06  054778FD          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF3FD0A  6616              mov.l   #1, r6
loc_FFF3FD0C:
  ; XREF IN: 0xFFF3FCE4(Code_Near_Jump), 0xFFF3FCEC(Code_Near_Jump)
  FFF3FD0C  5B61              movu.b  r6, r1
  FFF3FD0E  3F6702            rtsd    #8, r6-r7

; ============================================================================
; Function: isr_vec_235
; Address:  0xFFF52FF7 - 0xFFF5300D (size=50 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF003AC (non-func) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF52EFF (isr_vec_239) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF52FF7..0xFFF5300D ---
isr_vec_235:
  ; XREF IN: 0xFFF003AC(Code_Near_Jump)
  FFF52FF7  FB520C0F0000      mov.l   #byte_F0C, r5  ; XREF OUT: 0x00000F0C:byte_F0C
  FFF52FFD  A8D4              mov.l   8[r5], r4
  FFF52FFF  A85B              mov.l   4[r5], r3
  FFF53001  EC52              mov.l   [r5], r2
  FFF53003  FB1E688208        mov.l   #SCI5_BASE, r1  ; XREF OUT: 0x00088268:SCI5_BASE
  FFF53008  5B44              movu.b  r4, r4
  FFF5300A  38F5FE            bra.w   loc_FFF52EFF  ; XREF OUT: 0xFFF52EFF:loc_FFF52EFF
; --- Chunk 0xFFF52EFF..0xFFF52F1B ---
loc_FFF52EFF:
  ; XREF IN: 0xFFF52FC6(Code_Near_Jump), 0xFFF5300A(Code_Near_Jump)
  FFF52EFF  EF3F              mov.l   r3, r15
  FFF52F01  EF43              mov.l   r4, r3
  FFF52F03  B11C              movu.b  5[r1], r4
  FFF52F05  ECF5              mov.l   [r15], r5
  FFF52F07  5B33              movu.b  r3, r3
  FFF52F09  FE0524            mov.b   r4, [r5, r2]
  FFF52F0C  ECF5              mov.l   [r15], r5
  FFF52F0E  6215              add     #1, r5
  FFF52F10  E3F5              mov.l   r5, [r15]
  FFF52F12  0684F3            cmp     [r15].l, r3
  FFF52F15  2A05              bgt.b   loc_FFF52F1A  ; XREF OUT: 0xFFF52F1A:loc_FFF52F1A
  FFF52F17  F8F600            mov.l   #0, [r15]
loc_FFF52F1A:
  ; XREF IN: 0xFFF52F15(Code_Near_Jump)
  FFF52F1A  02                rts

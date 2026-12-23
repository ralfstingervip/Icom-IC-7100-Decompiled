; ============================================================================
; Function: isr_vec_239
; Address:  0xFFF52FB3 - 0xFFF52FC9 (size=50 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF003BC (non-func) [Code_Near_Jump]
;   <- 0xFFF5300A (isr_vec_235) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF52FB3..0xFFF52FC9 ---
isr_vec_239:
  ; XREF IN: 0xFFF003BC(Code_Near_Jump)
  FFF52FB3  FB52EC0E0000      mov.l   #byte_EEC, r5  ; XREF OUT: 0x00000EEC:byte_EEC
  FFF52FB9  A8D4              mov.l   8[r5], r4
  FFF52FBB  A85B              mov.l   4[r5], r3
  FFF52FBD  EC52              mov.l   [r5], r2
  FFF52FBF  FB1E708208        mov.l   #SCI6_BASE, r1  ; XREF OUT: 0x00088270:SCI6_BASE
  FFF52FC4  5B44              movu.b  r4, r4
  FFF52FC6  3839FF            bra.w   loc_FFF52EFF  ; XREF OUT: 0xFFF52EFF:loc_FFF52EFF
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

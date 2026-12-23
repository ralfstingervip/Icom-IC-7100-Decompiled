; ============================================================================
; Function: sub_FFF0C9C9
; Address:  0xFFF0C9C9 - 0xFFF0CA0D (size=87 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF0C999 (sub_FFF0C95B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0C852 (sub_FFF0C852) [Code_Near_Call]
;   -> 0xFFF0CA2C (isr_vec_222) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF0C9C9..0xFFF0CA0D ---
sub_FFF0C9C9:
  ; XREF IN: 0xFFF0C999(Code_Near_Call)
  FFF0C9C9  FB22F8030000      mov.l   #byte_3F8, r2  ; XREF OUT: 0x000003F8:byte_3F8
  FFF0C9CF  EC25              mov.l   [r2], r5
  FFF0C9D1  FB32CC8A0000      mov.l   #byte_8ACC, r3  ; XREF OUT: 0x00008ACC:byte_8ACC
  FFF0C9D7  FE0531            mov.b   r1, [r5, r3]
  FFF0C9DA  6215              add     #1, r5
  FFF0C9DC  E325              mov.l   r5, [r2]
  FFF0C9DE  6155              cmp     #5, r5
  FFF0C9E0  232B              bltu.b  loc_FFF0CA0B  ; XREF OUT: 0xFFF0CA0B:loc_FFF0CA0B
  FFF0C9E2  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C9E8  F55611            btst    #6, 11h[r5].b
  FFF0C9EB  FCDB42            scgeu.l r4
  FFF0C9EE  14                beq.s   loc_FFF0C9F2  ; XREF OUT: 0xFFF0C9F2:loc_FFF0C9F2
  FFF0C9EF  F15511            bset    #5, 11h[r5].b
loc_FFF0C9F2:
  ; XREF IN: 0xFFF0C9EE(Code_Near_Jump)
  FFF0C9F2  F15E11            bclr    #6, 11h[r5].b
  FFF0C9F5  395DFE            bsr.w   sub_FFF0C852  ; XREF OUT: 0xFFF0C852:sub_FFF0C852
  FFF0C9F8  FB32CC8A0000      mov.l   #byte_8ACC, r3  ; XREF OUT: 0x00008ACC:byte_8ACC
  FFF0C9FE  FB22F8030000      mov.l   #byte_3F8, r2  ; XREF OUT: 0x000003F8:byte_3F8
  FFF0CA04  F83400            mov.b   #0, [r3]
  FFF0CA07  F82600            mov.l   #0, [r2]
  FFF0CA0A  02                rts
loc_FFF0CA0B:
  ; XREF IN: 0xFFF0C9E0(Code_Near_Jump)
  FFF0CA0B  2E21              bra.b   loc_FFF0CA2C  ; XREF OUT: 0xFFF0CA2C:loc_FFF0CA2C
; --- Chunk 0xFFF0CA2C..0xFFF0CA3F ---
loc_FFF0CA2C:
  ; XREF IN: 0xFFF0CA0B(Code_Near_Jump), 0xFFF0CA17(Code_Near_Jump), 0xFFF0CA1C(Code_Near_Jump), 0xFFF0D725(Code_Near_Jump)
  FFF0CA2C  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0CA32  FB42F8030000      mov.l   #byte_3F8, r4  ; XREF OUT: 0x000003F8:byte_3F8
  FFF0CA38  F15611            bset    #6, 11h[r5].b
  FFF0CA3B  F84600            mov.l   #0, [r4]
  FFF0CA3E  02                rts

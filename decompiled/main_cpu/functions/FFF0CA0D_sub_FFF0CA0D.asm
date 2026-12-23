; ============================================================================
; Function: sub_FFF0CA0D
; Address:  0xFFF0CA0D - 0xFFF0CA2C (size=50 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF0C9A0 (sub_FFF0C95B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0CA2C (isr_vec_222) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF0CA0D..0xFFF0CA2C ---
sub_FFF0CA0D:
  ; XREF IN: 0xFFF0C9A0(Code_Near_Call)
  FFF0CA0D  FB32F8030000      mov.l   #byte_3F8, r3  ; XREF OUT: 0x000003F8:byte_3F8
  FFF0CA13  EC35              mov.l   [r3], r5
  FFF0CA15  6105              cmp     #0, r5
  FFF0CA17  2015              beq.b   loc_FFF0CA2C  ; XREF OUT: 0xFFF0CA2C:loc_FFF0CA2C
  FFF0CA19  755550            cmp     #50h, r5 ; 'P'
  FFF0CA1C  2210              bgeu.b  loc_FFF0CA2C  ; XREF OUT: 0xFFF0CA2C:loc_FFF0CA2C
  FFF0CA1E  FB42CC8A0000      mov.l   #byte_8ACC, r4  ; XREF OUT: 0x00008ACC:byte_8ACC
  FFF0CA24  FE0541            mov.b   r1, [r5, r4]
  FFF0CA27  6215              add     #1, r5
  FFF0CA29  E335              mov.l   r5, [r3]
  FFF0CA2B  02                rts
; --- Chunk 0xFFF0CA2C..0xFFF0CA3F ---
loc_FFF0CA2C:
  ; XREF IN: 0xFFF0CA0B(Code_Near_Jump), 0xFFF0CA17(Code_Near_Jump), 0xFFF0CA1C(Code_Near_Jump), 0xFFF0D725(Code_Near_Jump)
  FFF0CA2C  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0CA32  FB42F8030000      mov.l   #byte_3F8, r4  ; XREF OUT: 0x000003F8:byte_3F8
  FFF0CA38  F15611            bset    #6, 11h[r5].b
  FFF0CA3B  F84600            mov.l   #0, [r4]
  FFF0CA3E  02                rts

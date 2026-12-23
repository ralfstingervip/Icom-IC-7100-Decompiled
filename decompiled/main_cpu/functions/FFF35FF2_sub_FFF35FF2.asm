; ============================================================================
; Function: sub_FFF35FF2
; Address:  0xFFF35FF2 - 0xFFF36059 (size=117 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF1B811 (sub_FFF1B771) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF36134 (sub_FFF36134) [Code_Near_Call]
;   -> 0xFFF3DEA8 (sub_FFF3DEA8) [Code_Near_Call]
;   -> 0xFFF3DFF7 (sub_FFF3DFF7) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF35FF2..0xFFF36059 ---
sub_FFF35FF2:
  ; XREF IN: 0xFFF1B811(Code_Near_Call)
  FFF35FF2  394201            bsr.w   sub_FFF36134  ; XREF OUT: 0xFFF36134:sub_FFF36134
  FFF35FF5  FB4274070000      mov.l   #byte_774, r4  ; XREF OUT: 0x00000774:byte_774
  FFF35FFB  F8422026D700      mov.l   #0D72620h, [r4]
  FFF36001  3C4401            mov.b   #1, 4[r4]
  FFF36004  3D4300            mov.w   #0, 6[r4]
  FFF36007  F949040201        mov.w   #102h, 8[r4]
  FFF3600C  3C4A00            mov.b   #0, 0Ah[r4]
  FFF3600F  F949065802        mov.w   #258h, 0Ch[r4]
  FFF36014  6605              mov.l   #0, r5
  FFF36016  FB4250080000      mov.l   #byte_850, r4  ; XREF OUT: 0x00000850:byte_850
  FFF3601C  E345              mov.l   r5, [r4]
  FFF3601E  FB426C080000      mov.l   #byte_86C, r4  ; XREF OUT: 0x0000086C:byte_86C
  FFF36024  E345              mov.l   r5, [r4]
  FFF36026  FB42BFD60000      mov.l   #byte_D6BF, r4  ; XREF OUT: 0x0000D6BF:byte_D6BF
  FFF3602C  C345              mov.b   r5, [r4]
  FFF3602E  FB4274070000      mov.l   #byte_774, r4  ; XREF OUT: 0x00000774:byte_774
  FFF36034  B3C5              movu.b  0Eh[r4], r5
  FFF36036  75252F            and     #2Fh, r5 ; '/'
  FFF36039  83C5              mov.b   r5, 0Eh[r4]
  FFF3603B  F1450E            bset    #5, 0Eh[r4].b
  FFF3603E  F5450E            btst    #5, 0Eh[r4].b
  FFF36041  FCDB52            scgeu.l r5
  FFF36044  FB42C9B10000      mov.l   #byte_B1C9, r4  ; XREF OUT: 0x0000B1C9:byte_B1C9
  FFF3604A  C345              mov.b   r5, [r4]
  FFF3604C  FB42CEB10000      mov.l   #byte_B1CE, r4  ; XREF OUT: 0x0000B1CE:byte_B1CE
  FFF36052  F84400            mov.b   #0, [r4]
  FFF36055  049F7C00          bra.a   loc_FFF3DCF4  ; XREF OUT: 0xFFF3DCF4:loc_FFF3DCF4
; --- Chunk 0xFFF3DCF4..0xFFF3DD02 ---
loc_FFF3DCF4:
  ; XREF IN: 0xFFF36055(Code_Near_Jump)
  FFF3DCF4  FB5283D90000      mov.l   #byte_D983, r5  ; XREF OUT: 0x0000D983:byte_D983
  FFF3DCFA  F051              bset    #1, [r5].b
  FFF3DCFC  39AC01            bsr.w   sub_FFF3DEA8  ; XREF OUT: 0xFFF3DEA8:sub_FFF3DEA8
  FFF3DCFF  38F802            bra.w   sub_FFF3DFF7  ; XREF OUT: 0xFFF3DFF7:sub_FFF3DFF7

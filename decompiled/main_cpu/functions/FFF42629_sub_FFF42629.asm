; ============================================================================
; Function: sub_FFF42629
; Address:  0xFFF42629 - 0xFFF4265D (size=108 bytes, chunks=2)
; Callers (4):
;   <- 0xFFF09F26 (sub_FFF09ECD) [Code_Near_Call]
;   <- 0xFFF1EFC8 (sub_FFF1EFB1) [Code_Near_Call]
;   <- 0xFFF426D8 (sub_FFF426A9) [Code_Near_Jump]
;   <- 0xFFF429FA (sub_FFF429AC) [Code_Near_Call]
; Callees (15):
;   -> 0xFFF05085 (sub_FFF05085) [Code_Near_Call]
;   -> 0xFFF1EC80 (sub_FFF1EC80) [Code_Near_Call]
;   -> 0xFFF238F8 (sub_FFF238F8) [Code_Near_Call]
;   -> 0xFFF22661 (sub_FFF22661) [Code_Near_Call]
;   -> 0xFFF226EA (sub_FFF226EA) [Code_Near_Call]
;   -> 0xFFF3ACD7 (sub_FFF3ACD7) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF423A3 (sub_FFF423A3) [Code_Near_Call]
;   -> 0xFFF3D9D0 (sub_FFF3D9D0) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF140A9 (sub_FFF140A9) [Code_Near_Call]
;   -> 0xFFF1763A (sub_FFF1763A) [Code_Near_Call]
;   -> 0xFFF42A39 (sub_FFF42A39) [Code_Near_Call]
;   -> 0xFFF4274D (sub_FFF42747) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF42629..0xFFF4265D ---
sub_FFF42629:
  ; XREF IN: 0xFFF09F26(Code_Near_Call), 0xFFF1EFC8(Code_Near_Call), 0xFFF429FA(Code_Near_Call)
  FFF42629  6040              sub     #4, sp
  FFF4262B  6611              mov.l   #1, r1
  FFF4262D  05582AFC          bsr.a   sub_FFF05085  ; XREF OUT: 0xFFF05085:sub_FFF05085
  FFF42631  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF42637  F056              bset    #6, [r5].b
  FFF42639  F451              btst    #1, [r5].b
  FFF4263B  1B                bne.s   loc_FFF4263E  ; XREF OUT: 0xFFF4263E:loc_FFF4263E
  FFF4263C  F055              bset    #5, [r5].b
loc_FFF4263E:
  ; XREF IN: 0xFFF4263B(Code_Near_Jump)
  FFF4263E  F054              bset    #4, [r5].b
  FFF42640  F80500            mov.w   #0, 4+var_4[sp]
  FFF42643  F000              bset    #0, [sp].b
  FFF42645  FB422BDA0000      mov.l   #byte_DA2B, r4  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF4264B  3C4A00            mov.b   #0, 0Ah[r4]
  FFF4264E  F057              bset    #7, [r5].b
  FFF42650  FB527ADA0000      mov.l   #byte_DA7A, r5  ; XREF OUT: 0x0000DA7A:byte_DA7A
  FFF42656  D005              mov.w   4+var_4[sp], [r5]
  FFF42658  6240              add     #4, sp
  FFF4265A  38B500            bra.w   loc_FFF4270F  ; XREF OUT: 0xFFF4270F:loc_FFF4270F
; --- Chunk 0xFFF4270F..0xFFF42747 ---
loc_FFF4270F:
  ; XREF IN: 0xFFF4265A(Code_Near_Jump), 0xFFF426D8(Code_Near_Jump)
  FFF4270F  6611              mov.l   #1, r1
  FFF42711  056FC5FD          bsr.a   sub_FFF1EC80  ; XREF OUT: 0xFFF1EC80:sub_FFF1EC80
  FFF42715  05E311FE          bsr.a   sub_FFF238F8  ; XREF OUT: 0xFFF238F8:sub_FFF238F8
  FFF42719  0548FFFD          bsr.a   sub_FFF22661  ; XREF OUT: 0xFFF22661:sub_FFF22661
  FFF4271D  05CDFFFD          bsr.a   sub_FFF226EA  ; XREF OUT: 0xFFF226EA:sub_FFF226EA
  FFF42721  05B685FF          bsr.a   sub_FFF3ACD7  ; XREF OUT: 0xFFF3ACD7:sub_FFF3ACD7
  FFF42725  05667AFF          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF42729  05E745FF          bsr.a   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
  FFF4272D  0576FCFF          bsr.a   sub_FFF423A3  ; XREF OUT: 0xFFF423A3:sub_FFF423A3
  FFF42731  059FB2FF          bsr.a   sub_FFF3D9D0  ; XREF OUT: 0xFFF3D9D0:sub_FFF3D9D0
  FFF42735  05C16102          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF42739  057019FD          bsr.a   sub_FFF140A9  ; XREF OUT: 0xFFF140A9:sub_FFF140A9
  FFF4273D  6611              mov.l   #1, r1
  FFF4273F  05FB4EFD          bsr.a   sub_FFF1763A  ; XREF OUT: 0xFFF1763A:sub_FFF1763A
  FFF42743  39F602            bsr.w   sub_FFF42A39  ; XREF OUT: 0xFFF42A39:sub_FFF42A39
  FFF42746  0F                bra.s   loc_FFF4274D  ; XREF OUT: 0xFFF4274D:loc_FFF4274D

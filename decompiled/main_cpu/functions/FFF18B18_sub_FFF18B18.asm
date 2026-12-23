; ============================================================================
; Function: sub_FFF18B18
; Address:  0xFFF18B18 - 0xFFF18BBE (size=166 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1834F (sub_FFF1832D) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF18BBE (sub_FFF18BBE) [Code_Near_Call]
;   -> 0xFFF3BD44 (sub_FFF3BD44) [Code_Near_Call]
;   -> 0xFFF212A4 (sub_FFF212A4) [Code_Near_Call]
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
; ============================================================================

sub_FFF18B18:
  ; XREF IN: 0xFFF1834F(Code_Near_Call)
  FFF18B18  6080              sub     #8, sp
  FFF18B1A  FB32F1B10000      mov.l   #byte_B1F1, r3  ; XREF OUT: 0x0000B1F1:byte_B1F1
  FFF18B20  C030              mov.b   [r3], 8+var_8[sp]
  FFF18B22  6611              mov.l   #1, r1
  FFF18B24  0506AD02          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF18B28  E40001            mov.l   8+var_8[sp], 8+var_4[sp]
  FFF18B2B  6101              cmp     #0, r1
  FFF18B2D  15                beq.s   loc_FFF18B32  ; XREF OUT: 0xFFF18B32:loc_FFF18B32
  FFF18B2E  6601              mov.l   #0, r1
  FFF18B30  2E0D              bra.b   loc_FFF18B3D  ; XREF OUT: 0xFFF18B3D:loc_FFF18B3D
loc_FFF18B32:
  ; XREF IN: 0xFFF18B2D(Code_Near_Jump)
  FFF18B32  398C00            bsr.w   sub_FFF18BBE  ; XREF OUT: 0xFFF18BBE:sub_FFF18BBE
  FFF18B35  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF18B3B  5441              or      [r4], r1
loc_FFF18B3D:
  ; XREF IN: 0xFFF18B30(Code_Near_Jump)
  FFF18B3D  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF18B43  7C01              btst    #0, r1
  FFF18B45  FCFD0204          bmgeu   #7, 8+var_4[sp].b
  FFF18B49  F454              btst    #4, [r5].b
  FFF18B4B  FCDB42            scgeu.l r4
  FFF18B4E  FB5286DA0000      mov.l   #byte_DA86, r5  ; XREF OUT: 0x0000DA86:byte_DA86
  FFF18B54  F457              btst    #7, [r5].b
  FFF18B56  FCDB52            scgeu.l r5
  FFF18B59  5754              or      r5, r4
  FFF18B5B  7C04              btst    #0, r4
  FFF18B5D  FCF90204          bmgeu   #6, 8+var_4[sp].b
  FFF18B61  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF18B67  F10D04            bclr    #5, 8+var_4[sp].b
  FFF18B6A  B959              movu.w  0Ah[r5], r1
  FFF18B6C  05D83102          bsr.a   sub_FFF3BD44  ; XREF OUT: 0xFFF3BD44:sub_FFF3BD44
  FFF18B70  F10C04            bclr    #4, 8+var_4[sp].b
  FFF18B73  6101              cmp     #0, r1
  FFF18B75  2126              bne.b   loc_FFF18B9B  ; XREF OUT: 0xFFF18B9B:loc_FFF18B9B
  FFF18B77  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF18B7D  B95D              movu.w  0Ah[r5], r5
  FFF18B7F  755529            cmp     #29h, r5 ; ')'
  FFF18B82  2019              beq.b   loc_FFF18B9B  ; XREF OUT: 0xFFF18B9B:loc_FFF18B9B
  FFF18B84  7555CB            cmp     #-35h, r5
  FFF18B87  2014              beq.b   loc_FFF18B9B  ; XREF OUT: 0xFFF18B9B:loc_FFF18B9B
  FFF18B89  051B8700          bsr.a   sub_FFF212A4  ; XREF OUT: 0xFFF212A4:sub_FFF212A4
  FFF18B8D  6111              cmp     #1, r1
  FFF18B8F  15                beq.s   loc_FFF18B94  ; XREF OUT: 0xFFF18B94:loc_FFF18B94
  FFF18B90  6121              cmp     #2, r1
  FFF18B92  16                beq.s   loc_FFF18B98  ; XREF OUT: 0xFFF18B98:loc_FFF18B98
  FFF18B93  08                bra.s   loc_FFF18B9B  ; XREF OUT: 0xFFF18B9B:loc_FFF18B9B
loc_FFF18B94:
  ; XREF IN: 0xFFF18B8F(Code_Near_Jump)
  FFF18B94  F10504            bset    #5, 8+var_4[sp].b
  FFF18B97  0C                bra.s   loc_FFF18B9B  ; XREF OUT: 0xFFF18B9B:loc_FFF18B9B
loc_FFF18B98:
  ; XREF IN: 0xFFF18B92(Code_Near_Jump)
  FFF18B98  F10404            bset    #4, 8+var_4[sp].b
loc_FFF18B9B:
  ; XREF IN: 0xFFF18B75(Code_Near_Jump), 0xFFF18B82(Code_Near_Jump), 0xFFF18B87(Code_Near_Jump), 0xFFF18B93(Code_Near_Jump), 0xFFF18B97(Code_Near_Jump)
  FFF18B9B  05E235FF          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF18B9F  6101              cmp     #0, r1
  FFF18BA1  14                beq.s   loc_FFF18BA5  ; XREF OUT: 0xFFF18BA5:loc_FFF18BA5
  FFF18BA2  3C0400            mov.b   #0, 8+var_4[sp]
loc_FFF18BA5:
  ; XREF IN: 0xFFF18BA1(Code_Near_Jump)
  FFF18BA5  B104              movu.b  8+var_4[sp], r4
  FFF18BA7  4404              cmp     8+var_8[sp], r4
  FFF18BA9  2013              beq.b   loc_FFF18BBC  ; XREF OUT: 0xFFF18BBC:loc_FFF18BBC
  FFF18BAB  FB32F1B10000      mov.l   #byte_B1F1, r3  ; XREF OUT: 0x0000B1F1:byte_B1F1
  FFF18BB1  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF18BB7  C10304            mov.b   8+var_4[sp], [r3]
  FFF18BBA  F054              bset    #4, [r5].b
loc_FFF18BBC:
  ; XREF IN: 0xFFF18BA9(Code_Near_Jump)
  FFF18BBC  6702              rtsd    #2

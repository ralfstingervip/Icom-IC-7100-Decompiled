; ============================================================================
; Function: sub_FFF426A9
; Address:  0xFFF426A9 - 0xFFF426DA (size=105 bytes, chunks=2)
; Callers (4):
;   <- 0xFFF09FAC (sub_FFF09ECD) [Code_Near_Call]
;   <- 0xFFF1EF35 (sub_FFF1EF1E) [Code_Near_Call]
;   <- 0xFFF428D5 (sub_FFF42830) [Code_Near_Call]
;   <- 0xFFF429F4 (sub_FFF429AC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4270F (sub_FFF42629) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF426A9..0xFFF426DA ---
sub_FFF426A9:
  ; XREF IN: 0xFFF09FAC(Code_Near_Call), 0xFFF1EF35(Code_Near_Call), 0xFFF429F4(Code_Near_Call)
  FFF426A9  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF426AF  F456              btst    #6, [r5].b
  FFF426B1  1A                bne.s   loc_FFF426BB  ; XREF OUT: 0xFFF426BB:loc_FFF426BB
  FFF426B2  FB4296DA0000      mov.l   #byte_DA96, r4  ; XREF OUT: 0x0000DA96:byte_DA96
  FFF426B8  F84400            mov.b   #0, [r4]
loc_FFF426BB:
  ; XREF IN: 0xFFF426B1(Code_Near_Jump)
  FFF426BB  0A                bra.s   loc_FFF426C5  ; XREF OUT: 0xFFF426C5:loc_FFF426C5
loc_FFF426BC:
  ; XREF IN: 0xFFF428D5(Code_Near_Call)
  FFF426BC  FB4296DA0000      mov.l   #byte_DA96, r4  ; XREF OUT: 0x0000DA96:byte_DA96
  FFF426C2  F84402            mov.b   #2, [r4]
loc_FFF426C5:
  ; XREF IN: 0xFFF426BB(Code_Near_Jump)
  FFF426C5  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF426CB  F05D              bclr    #5, [r5].b
  FFF426CD  F057              bset    #7, [r5].b
  FFF426CF  FB427ADA0000      mov.l   #byte_DA7A, r4  ; XREF OUT: 0x0000DA7A:byte_DA7A
  FFF426D5  F84500            mov.w   #0, [r4]
  FFF426D8  2E37              bra.b   loc_FFF4270F  ; XREF OUT: 0xFFF4270F:loc_FFF4270F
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

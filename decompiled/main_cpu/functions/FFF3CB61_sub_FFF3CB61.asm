; ============================================================================
; Function: sub_FFF3CB61
; Address:  0xFFF3CB61 - 0xFFF3CB67 (size=101 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF3CB69 (sub_FFF3CB67) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF3CB61..0xFFF3CB67 ---
sub_FFF3CB61:
  ; XREF IN: 0xFFF829B0(Data_Offset)
  FFF3CB61  6611              mov.l   #1, r1
  FFF3CB63  047E3301          bra.a   loc_FFF4FEE1  ; XREF OUT: 0xFFF4FEE1:loc_FFF4FEE1
; --- Chunk 0xFFF4FEE1..0xFFF4FF40 ---
loc_FFF4FEE1:
  ; XREF IN: 0xFFF3CB63(Code_Near_Jump), 0xFFF3CB69(Code_Near_Jump)
  FFF4FEE1  5B11              movu.b  r1, r1
  FFF4FEE3  6111              cmp     #1, r1
  FFF4FEE5  2031              beq.b   loc_FFF4FF16  ; XREF OUT: 0xFFF4FF16:loc_FFF4FF16
  FFF4FEE7  6121              cmp     #2, r1
  FFF4FEE9  2156              bne.b   loc_FFF4FF3F  ; XREF OUT: 0xFFF4FF3F:loc_FFF4FF3F
  FFF4FEEB  FB3220C30000      mov.l   #byte_C320, r3  ; XREF OUT: 0x0000C320:byte_C320
  FFF4FEF1  B03C              movu.b  1[r3], r4
  FFF4FEF3  FB522CE90000      mov.l   #byte_E92C, r5  ; XREF OUT: 0x0000E92C:byte_E92C
  FFF4FEF9  F05E              bclr    #6, [r5].b
  FFF4FEFB  6124              cmp     #2, r4
  FFF4FEFD  200D              beq.b   loc_FFF4FF0A  ; XREF OUT: 0xFFF4FF0A:loc_FFF4FF0A
  FFF4FEFF  F457              btst    #7, [r5].b
  FFF4FF01  203E              beq.b   loc_FFF4FF3F  ; XREF OUT: 0xFFF4FF3F:loc_FFF4FF3F
  FFF4FF03  F83402            mov.b   #2, [r3]
  FFF4FF06  F05F              bclr    #7, [r5].b
  FFF4FF08  2E37              bra.b   loc_FFF4FF3F  ; XREF OUT: 0xFFF4FF3F:loc_FFF4FF3F
loc_FFF4FF0A:
  ; XREF IN: 0xFFF4FEFD(Code_Near_Jump)
  FFF4FF0A  5834              movu.b  [r3], r4
  FFF4FF0C  6124              cmp     #2, r4
  FFF4FF0E  2131              bne.b   loc_FFF4FF3F  ; XREF OUT: 0xFFF4FF3F:loc_FFF4FF3F
  FFF4FF10  F83400            mov.b   #0, [r3]
  FFF4FF13  F057              bset    #7, [r5].b
  FFF4FF15  02                rts
loc_FFF4FF16:
  ; XREF IN: 0xFFF4FEE5(Code_Near_Jump)
  FFF4FF16  FB3220C30000      mov.l   #byte_C320, r3  ; XREF OUT: 0x0000C320:byte_C320
  FFF4FF1C  5834              movu.b  [r3], r4
  FFF4FF1E  FB522CE90000      mov.l   #byte_E92C, r5  ; XREF OUT: 0x0000E92C:byte_E92C
  FFF4FF24  F05F              bclr    #7, [r5].b
  FFF4FF26  6124              cmp     #2, r4
  FFF4FF28  200C              beq.b   loc_FFF4FF34  ; XREF OUT: 0xFFF4FF34:loc_FFF4FF34
  FFF4FF2A  F456              btst    #6, [r5].b
  FFF4FF2C  2013              beq.b   loc_FFF4FF3F  ; XREF OUT: 0xFFF4FF3F:loc_FFF4FF3F
  FFF4FF2E  3C3102            mov.b   #2, 1[r3]
  FFF4FF31  F05E              bclr    #6, [r5].b
  FFF4FF33  02                rts
loc_FFF4FF34:
  ; XREF IN: 0xFFF4FF28(Code_Near_Jump)
  FFF4FF34  B03C              movu.b  1[r3], r4
  FFF4FF36  6124              cmp     #2, r4
  FFF4FF38  1F                bne.s   loc_FFF4FF3F  ; XREF OUT: 0xFFF4FF3F:loc_FFF4FF3F
  FFF4FF39  3C3100            mov.b   #0, 1[r3]
  FFF4FF3C  F056              bset    #6, [r5].b
  FFF4FF3E  02                rts
loc_FFF4FF3F:
  ; XREF IN: 0xFFF4FEE9(Code_Near_Jump), 0xFFF4FF01(Code_Near_Jump), 0xFFF4FF08(Code_Near_Jump), 0xFFF4FF0E(Code_Near_Jump), 0xFFF4FF2C(Code_Near_Jump), 0xFFF4FF38(Code_Near_Jump)
  FFF4FF3F  02                rts

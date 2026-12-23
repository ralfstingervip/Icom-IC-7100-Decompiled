; ============================================================================
; Function: sub_FFF2DA5A
; Address:  0xFFF2DA5A - 0xFFF2DAAE (size=84 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF2DC9D (sub_FFF2DC9D) [Code_Near_Call]
;   -> 0xFFF2D037 (sub_FFF2D037) [Code_Near_Call]
;   -> 0xFFF2C54B (sub_FFF2C54B) [Code_Near_Call]
; ============================================================================

sub_FFF2DA5A:
  ; XREF IN: 0xFFF85B98(Data_Offset)
  FFF2DA5A  6E67              pushm   r6-r7
  FFF2DA5C  6080              sub     #8, sp
  FFF2DA5E  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2DA64  EF27              mov.l   r2, r7
  FFF2DA66  EF12              mov.l   r1, r2
  FFF2DA68  B05E              movu.b  1[r5], r6
  FFF2DA6A  EF01              mov.l   sp, r1
  FFF2DA6C  6613              mov.l   #1, r3
  FFF2DA6E  392F02            bsr.w   sub_FFF2DC9D  ; XREF OUT: 0xFFF2DC9D:sub_FFF2DC9D
  FFF2DA71  710104            add     #8+var_4, sp, r1
  FFF2DA74  6613              mov.l   #1, r3
  FFF2DA76  EF72              mov.l   r7, r2
  FFF2DA78  392502            bsr.w   sub_FFF2DC9D  ; XREF OUT: 0xFFF2DC9D:sub_FFF2DC9D
  FFF2DA7B  6C16              shll    #1, r6
  FFF2DA7D  FB42C0C10000      mov.l   #byte_C1C0, r4  ; XREF OUT: 0x0000C1C0:byte_C1C0
  FFF2DA83  6C26              shll    #2, r6
  FFF2DA85  EC03              mov.l   8+var_8[sp], r3
  FFF2DA87  4B64              add     r6, r4
  FFF2DA89  068443            cmp     [r4].l, r3
  FFF2DA8C  19                bne.s   loc_FFF2DA95  ; XREF OUT: 0xFFF2DA95:loc_FFF2DA95
  FFF2DA8D  A84D              mov.l   4[r4], r5
  FFF2DA8F  06850501          cmp     8+var_4[sp].l, r5
  FFF2DA93  2016              beq.b   loc_FFF2DAA9  ; XREF OUT: 0xFFF2DAA9:loc_FFF2DAA9
loc_FFF2DA95:
  ; XREF IN: 0xFFF2DA8C(Code_Near_Jump)
  FFF2DA95  E343              mov.l   r3, [r4]
  FFF2DA97  E5040101          mov.l   8+var_4[sp], 4[r4]
  FFF2DA9B  399CF5            bsr.w   sub_FFF2D037  ; XREF OUT: 0xFFF2D037:sub_FFF2D037
  FFF2DA9E  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2DAA4  5851              movu.b  [r5], r1
  FFF2DAA6  39A5EA            bsr.w   sub_FFF2C54B  ; XREF OUT: 0xFFF2C54B:sub_FFF2C54B
loc_FFF2DAA9:
  ; XREF IN: 0xFFF2DA93(Code_Near_Jump)
  FFF2DAA9  6611              mov.l   #1, r1
  FFF2DAAB  3F6704            rtsd    #10h, r6-r7

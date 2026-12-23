; ============================================================================
; Function: sub_FFF13AB3
; Address:  0xFFF13AB3 - 0xFFF13BB8 (size=261 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF13E4D (sub_FFF13E1D) [Code_Near_Call]
; ============================================================================

sub_FFF13AB3:
  ; XREF IN: 0xFFF13E4D(Code_Near_Call)
  FFF13AB3  6E67              pushm   r6-r7
  FFF13AB5  6040              sub     #4, sp
  FFF13AB7  FB72F21A0100      mov.l   #byte_11AF2, r7  ; XREF OUT: 0x00011AF2:byte_11AF2
  FFF13ABD  5875              movu.b  [r7], r5
  FFF13ABF  6105              cmp     #0, r5
  FFF13AC1  3AF400            beq.w   loc_FFF13BB5  ; XREF OUT: 0xFFF13BB5:loc_FFF13BB5
  FFF13AC4  FBF2B6CB0107      mov.l   #701CBB6h, r15
  FFF13ACA  5CF3              movu.w  [r15], r3
  FFF13ACC  06C5F301          cmp     2[r15].uw, r3
  FFF13AD0  3AE200            beq.w   loc_FFF13BB2  ; XREF OUT: 0xFFF13BB2:loc_FFF13BB2
  FFF13AD3  FB62DCEC0007      mov.l   #700ECDCh, r6
  FFF13AD9  EF35              mov.l   r3, r5
  FFF13ADB  FB42F31A0100      mov.l   #byte_11AF3, r4  ; XREF OUT: 0x00011AF3:byte_11AF3
  FFF13AE1  7615A300          mul     #0A3h, r5
  FFF13AE5  716203            add     #3, r6, r2
  FFF13AE8  F84401            mov.b   #1, [r4]
  FFF13AEB  FB12C6D70000      mov.l   #byte_D7C6, r1  ; XREF OUT: 0x0000D7C6:byte_D7C6
  FFF13AF1  4B52              add     r5, r2
  FFF13AF3  7543A0            mov.l   #-60h, r3
  FFF13AF6  7F8F              smovf
  FFF13AF8  FBF2B6CB0107      mov.l   #701CBB6h, r15
  FFF13AFE  5CF3              movu.w  [r15], r3
  FFF13B00  FB42918D0000      mov.l   #byte_8D91, r4  ; XREF OUT: 0x00008D91:byte_8D91
  FFF13B06  EF35              mov.l   r3, r5
  FFF13B08  7615A300          mul     #0A3h, r5
  FFF13B0C  4B56              add     r5, r6
  FFF13B0E  C064              mov.b   [r6], [r4]
  FFF13B10  B06C              movu.b  1[r6], r4
  FFF13B12  FB52C62C0000      mov.l   #byte_2CC6, r5  ; XREF OUT: 0x00002CC6:byte_2CC6
  FFF13B18  6C84              shll    #8, r4
  FFF13B1A  496402            add     2[r6], r4
  FFF13B1D  6213              add     #1, r3
  FFF13B1F  D354              mov.w   r4, [r5]
  FFF13B21  5F35              movu.w  r3, r5
  FFF13B23  D3F3              mov.w   r3, [r15]
  FFF13B25  76055E01          cmp     #15Eh, r5
  FFF13B29  1C                bne.s   loc_FFF13B2D  ; XREF OUT: 0xFFF13B2D:loc_FFF13B2D
  FFF13B2A  F8F500            mov.w   #0, [r15]
loc_FFF13B2D:
  ; XREF IN: 0xFFF13B29(Code_Near_Jump)
  FFF13B2D  FB3E007008        mov.l   #ICU_IR_BASE, r3  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF13B32  F138FC            bclr    #0, 0FCh[r3].b
  FFF13B35  5A358E03          movu.b  38Eh[r3], r5
  FFF13B39  FB2E022508        mov.l   #byte_82502, r2  ; XREF OUT: 0x00082502:byte_82502
  FFF13B3E  7625F800          and     #0F8h, r5
  FFF13B42  6535              or      #3, r5
  FFF13B44  CB358E03          mov.b   r5, 38Eh[r3]
  FFF13B48  5A34FC01          movu.b  1FCh[r3], r4
  FFF13B4C  7541FF            mov.l   #-1, r1
  FFF13B4F  7624FC00          and     #0FCh, r4
  FFF13B53  7814              bset    #1, r4
  FFF13B55  CB34FC01          mov.b   r4, 1FCh[r3]
  FFF13B59  F2341F02          bset    #4, 21Fh[r3].b
  FFF13B5D  FB3E102008        mov.l   #byte_82010, r3  ; XREF OUT: 0x00082010:byte_82010
  FFF13B62  FB4E208308        mov.l   #byte_88320, r4  ; XREF OUT: 0x00088320:byte_88320
  FFF13B67  714512            add     #12h, r4, r5
  FFF13B6A  F238FF03          bclr    #0, 3FFh[r3].b
  FFF13B6E  F238FE03          bclr    #0, 3FEh[r3].b
  FFF13B72  F832C6D70000      mov.l   #byte_D7C6, [r3]  ; XREF OUT: 0x0000D7C6:byte_D7C6
  FFF13B78  A03D              mov.l   r5, 4[r3]
  FFF13B7A  3E32A0            mov.l   #-60h, 8[r3]
  FFF13B7D  F12615            bset    #6, 15h[r2].b
  FFF13B80  C301              mov.b   r1, 4+var_4[sp]
loc_FFF13B82:
  ; XREF IN: 0xFFF13B91(Code_Near_Jump)
  FFF13B82  F54701            btst    #7, 1[r4].b
  FFF13B85  200E              beq.b   loc_FFF13B93  ; XREF OUT: 0xFFF13B93:loc_FFF13B93
  FFF13B87  5805              movu.b  4+var_4[sp], r5
  FFF13B89  5806              movu.b  4+var_4[sp], r6
  FFF13B8B  6016              sub     #1, r6
  FFF13B8D  C306              mov.b   r6, 4+var_4[sp]
  FFF13B8F  6105              cmp     #0, r5
  FFF13B91  21F1              bne.b   loc_FFF13B82  ; XREF OUT: 0xFFF13B82:loc_FFF13B82
loc_FFF13B93:
  ; XREF IN: 0xFFF13B85(Code_Near_Jump)
  FFF13B93  F14101            bset    #1, 1[r4].b
  FFF13B96  C301              mov.b   r1, 4+var_4[sp]
loc_FFF13B98:
  ; XREF IN: 0xFFF13BA7(Code_Near_Jump)
  FFF13B98  F54709            btst    #7, 9[r4].b
  FFF13B9B  210E              bne.b   loc_FFF13BA9  ; XREF OUT: 0xFFF13BA9:loc_FFF13BA9
  FFF13B9D  5805              movu.b  4+var_4[sp], r5
  FFF13B9F  5801              movu.b  4+var_4[sp], r1
  FFF13BA1  6011              sub     #1, r1
  FFF13BA3  C301              mov.b   r1, 4+var_4[sp]
  FFF13BA5  6105              cmp     #0, r5
  FFF13BA7  21F1              bne.b   loc_FFF13B98  ; XREF OUT: 0xFFF13B98:loc_FFF13B98
loc_FFF13BA9:
  ; XREF IN: 0xFFF13B9B(Code_Near_Jump)
  FFF13BA9  3CC2AA            mov.b   #-56h, 12h[r4]
  FFF13BAC  F020              bset    #0, [r2].b
  FFF13BAE  F230FF03          bset    #0, 3FFh[r3].b
loc_FFF13BB2:
  ; XREF IN: 0xFFF13AD0(Code_Near_Jump)
  FFF13BB2  F87400            mov.b   #0, [r7]
loc_FFF13BB5:
  ; XREF IN: 0xFFF13AC1(Code_Near_Jump)
  FFF13BB5  3F6703            rtsd    #0Ch, r6-r7

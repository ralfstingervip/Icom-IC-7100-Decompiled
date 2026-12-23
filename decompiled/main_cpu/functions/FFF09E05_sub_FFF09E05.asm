; ============================================================================
; Function: sub_FFF09E05
; Address:  0xFFF09E05 - 0xFFF09E69 (size=100 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF082E7 (sub_FFF082E7) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Call]
; ============================================================================

sub_FFF09E05:
  ; XREF IN: 0xFFF7DC34(Data_Offset)
  FFF09E05  6E67              pushm   r6-r7
  FFF09E07  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF09E0D  B0D9              movu.b  3[r5], r1
  FFF09E0F  6627              mov.l   #2, r7
  FFF09E11  39D6E4            bsr.w   sub_FFF082E7  ; XREF OUT: 0xFFF082E7:sub_FFF082E7
  FFF09E14  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF09E1A  EF16              mov.l   r1, r6
  FFF09E1C  F457              btst    #7, [r5].b
  FFF09E1E  2146              bne.b   loc_FFF09E64  ; XREF OUT: 0xFFF09E64:loc_FFF09E64
  FFF09E20  058A9703          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF09E24  6101              cmp     #0, r1
  FFF09E26  213E              bne.b   loc_FFF09E64  ; XREF OUT: 0xFFF09E64:loc_FFF09E64
  FFF09E28  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF09E2E  5845              movu.b  [r4], r5
  FFF09E30  6105              cmp     #0, r5
  FFF09E32  2032              beq.b   loc_FFF09E64  ; XREF OUT: 0xFFF09E64:loc_FFF09E64
  FFF09E34  7556FF            cmp     #-1, r6
  FFF09E37  202D              beq.b   loc_FFF09E64  ; XREF OUT: 0xFFF09E64:loc_FFF09E64
  FFF09E39  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF09E3F  F457              btst    #7, [r5].b
  FFF09E41  2015              beq.b   loc_FFF09E56  ; XREF OUT: 0xFFF09E56:loc_FFF09E56
  FFF09E43  059A3801          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF09E47  6151              cmp     #5, r1
  FFF09E49  210D              bne.b   loc_FFF09E56  ; XREF OUT: 0xFFF09E56:loc_FFF09E56
  FFF09E4B  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF09E51  45460E            cmp     0Eh[r4], r6
  FFF09E54  2110              bne.b   loc_FFF09E64  ; XREF OUT: 0xFFF09E64:loc_FFF09E64
loc_FFF09E56:
  ; XREF IN: 0xFFF09E41(Code_Near_Jump), 0xFFF09E49(Code_Near_Jump)
  FFF09E56  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF09E5C  83C6              mov.b   r6, 0Eh[r4]
  FFF09E5E  059A5003          bsr.a   sub_FFF3EEF8  ; XREF OUT: 0xFFF3EEF8:sub_FFF3EEF8
  FFF09E62  6607              mov.l   #0, r7
loc_FFF09E64:
  ; XREF IN: 0xFFF09E1E(Code_Near_Jump), 0xFFF09E26(Code_Near_Jump), 0xFFF09E32(Code_Near_Jump), 0xFFF09E37(Code_Near_Jump), 0xFFF09E54(Code_Near_Jump)
  FFF09E64  EF71              mov.l   r7, r1
  FFF09E66  3F6702            rtsd    #8, r6-r7

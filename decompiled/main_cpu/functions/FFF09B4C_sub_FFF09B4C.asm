; ============================================================================
; Function: sub_FFF09B4C
; Address:  0xFFF09B4C - 0xFFF09BBD (size=113 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Call]
; ============================================================================

sub_FFF09B4C:
  ; XREF IN: 0xFFF7DAA4(Data_Offset)
  FFF09B4C  6E67              pushm   r6-r7
  FFF09B4E  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF09B54  B0DF              movu.b  3[r5], r7
  FFF09B56  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF09B5C  6626              mov.l   #2, r6
  FFF09B5E  F457              btst    #7, [r5].b
  FFF09B60  2158              bne.b   loc_FFF09BB8  ; XREF OUT: 0xFFF09BB8:loc_FFF09BB8
  FFF09B62  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF09B68  5845              movu.b  [r4], r5
  FFF09B6A  6105              cmp     #0, r5
  FFF09B6C  204C              beq.b   loc_FFF09BB8  ; XREF OUT: 0xFFF09BB8:loc_FFF09BB8
  FFF09B6E  6127              cmp     #2, r7
  FFF09B70  2A48              bgt.b   loc_FFF09BB8  ; XREF OUT: 0xFFF09BB8:loc_FFF09BB8
  FFF09B72  05389A03          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF09B76  6101              cmp     #0, r1
  FFF09B78  2140              bne.b   loc_FFF09BB8  ; XREF OUT: 0xFFF09BB8:loc_FFF09BB8
  FFF09B7A  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF09B80  F457              btst    #7, [r5].b
  FFF09B82  201C              beq.b   loc_FFF09B9E  ; XREF OUT: 0xFFF09B9E:loc_FFF09B9E
  FFF09B84  05593B01          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF09B88  6151              cmp     #5, r1
  FFF09B8A  2114              bne.b   loc_FFF09B9E  ; XREF OUT: 0xFFF09B9E:loc_FFF09B9E
  FFF09B8C  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF09B92  B14D              movu.b  5[r4], r5
  FFF09B94  6DB5              shll    #1Bh, r5
  FFF09B96  69E5              shlr    #1Eh, r5
  FFF09B98  5B54              movu.b  r5, r4
  FFF09B9A  4774              cmp     r7, r4
  FFF09B9C  211C              bne.b   loc_FFF09BB8  ; XREF OUT: 0xFFF09BB8:loc_FFF09BB8
loc_FFF09B9E:
  ; XREF IN: 0xFFF09B82(Code_Near_Jump), 0xFFF09B8A(Code_Near_Jump)
  FFF09B9E  FB32C1D50000      mov.l   #byte_D5C1, r3  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF09BA4  B13C              movu.b  5[r3], r4
  FFF09BA6  6437              and     #3, r7
  FFF09BA8  7624E700          and     #0E7h, r4
  FFF09BAC  6C37              shll    #3, r7
  FFF09BAE  5774              or      r7, r4
  FFF09BB0  813C              mov.b   r4, 5[r3]
  FFF09BB2  05465303          bsr.a   sub_FFF3EEF8  ; XREF OUT: 0xFFF3EEF8:sub_FFF3EEF8
  FFF09BB6  6606              mov.l   #0, r6
loc_FFF09BB8:
  ; XREF IN: 0xFFF09B60(Code_Near_Jump), 0xFFF09B6C(Code_Near_Jump), 0xFFF09B70(Code_Near_Jump), 0xFFF09B78(Code_Near_Jump), 0xFFF09B9C(Code_Near_Jump)
  FFF09BB8  EF61              mov.l   r6, r1
  FFF09BBA  3F6702            rtsd    #8, r6-r7

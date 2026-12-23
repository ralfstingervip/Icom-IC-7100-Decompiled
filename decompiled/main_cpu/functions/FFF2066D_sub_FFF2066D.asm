; ============================================================================
; Function: sub_FFF2066D
; Address:  0xFFF2066D - 0xFFF206F8 (size=139 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF2076D (sub_FFF2076D) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF2066D:
  ; XREF IN: 0xFFF7F3C4(Data_Offset)
  FFF2066D  7EA6              push.l  r6
  FFF2066F  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF20675  5834              movu.b  [r3], r4
  FFF20677  FB5291B5F9FF      mov.l   #unk_FFF9B591, r5  ; XREF OUT: 0xFFF9B591:unk_FFF9B591
  FFF2067D  FEC456            movu.b  [r4, r5], r6
  FFF20680  05B4E201          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF20684  058EE301          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF20688  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2068E  F457              btst    #7, [r5].b
  FFF20690  2152              bne.b   loc_FFF206E2  ; XREF OUT: 0xFFF206E2:loc_FFF206E2
  FFF20692  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF20698  B145              movu.b  4[r4], r5
  FFF2069A  64F5              and     #0Fh, r5
  FFF2069C  6185              cmp     #8, r5
  FFF2069E  210C              bne.b   loc_FFF206AA  ; XREF OUT: 0xFFF206AA:loc_FFF206AA
  FFF206A0  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF206A6  F457              btst    #7, [r5].b
  FFF206A8  213A              bne.b   loc_FFF206E2  ; XREF OUT: 0xFFF206E2:loc_FFF206E2
loc_FFF206AA:
  ; XREF IN: 0xFFF2069E(Code_Near_Jump)
  FFF206AA  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF206B0  5A45B105          movu.b  5B1h[r4], r5
  FFF206B4  6105              cmp     #0, r5
  FFF206B6  212C              bne.b   loc_FFF206E2  ; XREF OUT: 0xFFF206E2:loc_FFF206E2
  FFF206B8  6166              cmp     #6, r6
  FFF206BA  210E              bne.b   loc_FFF206C8  ; XREF OUT: 0xFFF206C8:loc_FFF206C8
  FFF206BC  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF206C2  5845              movu.b  [r4], r5
  FFF206C4  6105              cmp     #0, r5
  FFF206C6  201C              beq.b   loc_FFF206E2  ; XREF OUT: 0xFFF206E2:loc_FFF206E2
loc_FFF206C8:
  ; XREF IN: 0xFFF206BA(Code_Near_Jump)
  FFF206C8  6602              mov.l   #0, r2
  FFF206CA  EF61              mov.l   r6, r1
  FFF206CC  39A100            bsr.w   sub_FFF2076D  ; XREF OUT: 0xFFF2076D:sub_FFF2076D
  FFF206CF  6603              mov.l   #0, r3
  FFF206D1  FB12F806F2FF      mov.l   #sub_FFF206F8, r1  ; XREF OUT: 0xFFF206F8:sub_FFF206F8
  FFF206D7  6624              mov.l   #2, r4
  FFF206D9  EF32              mov.l   r3, r2
  FFF206DB  3975E5            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF206DE  6616              mov.l   #1, r6
  FFF206E0  2E13              bra.b   loc_FFF206F3  ; XREF OUT: 0xFFF206F3:loc_FFF206F3
loc_FFF206E2:
  ; XREF IN: 0xFFF20690(Code_Near_Jump), 0xFFF206A8(Code_Near_Jump), 0xFFF206B6(Code_Near_Jump), 0xFFF206C6(Code_Near_Jump)
  FFF206E2  6603              mov.l   #0, r3
  FFF206E4  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF206EA  6614              mov.l   #1, r4
  FFF206EC  EF32              mov.l   r3, r2
  FFF206EE  3962E5            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF206F1  6626              mov.l   #2, r6
loc_FFF206F3:
  ; XREF IN: 0xFFF206E0(Code_Near_Jump)
  FFF206F3  EF61              mov.l   r6, r1
  FFF206F5  3F6601            rtsd    #4, r6-r6

; ============================================================================
; Function: sub_FFF09AB3
; Address:  0xFFF09AB3 - 0xFFF09B14 (size=97 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
;   -> 0xFFF1A920 (sub_FFF1A920) [Code_Near_Call]
;   -> 0xFFF1A938 (sub_FFF1A938) [Code_Near_Call]
; ============================================================================

sub_FFF09AB3:
  ; XREF IN: 0xFFF7DA74(Data_Offset)
  FFF09AB3  6E69              pushm   r6-r9
  FFF09AB5  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF09ABB  595903            movu.b  3[r5], r9
  FFF09ABE  6628              mov.l   #2, r8
  FFF09AC0  6119              cmp     #1, r9
  FFF09AC2  2A4D              bgt.b   loc_FFF09B0F  ; XREF OUT: 0xFFF09B0F:loc_FFF09B0F
  FFF09AC4  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF09ACA  B241              movu.b  8[r4], r1
  FFF09ACC  F54709            btst    #7, 9[r4].b
  FFF09ACF  FCDB22            scgeu.l r2
  FFF09AD2  64F1              and     #0Fh, r1
  FFF09AD4  05B34900          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF09AD8  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF09ADE  B245              movu.b  8[r4], r5
  FFF09AE0  EF17              mov.l   r1, r7
  FFF09AE2  6845              shlr    #4, r5
  FFF09AE4  5B56              movu.b  r5, r6
  FFF09AE6  FB52E9D50000      mov.l   #byte_D5E9, r5  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF09AEC  EF12              mov.l   r1, r2
  FFF09AEE  5851              movu.b  [r5], r1
  FFF09AF0  EF63              mov.l   r6, r3
  FFF09AF2  052E0E01          bsr.a   sub_FFF1A920  ; XREF OUT: 0xFFF1A920:sub_FFF1A920
  FFF09AF6  7551FF            cmp     #-1, r1
  FFF09AF9  2016              beq.b   loc_FFF09B0F  ; XREF OUT: 0xFFF09B0F:loc_FFF09B0F
  FFF09AFB  FB52E9D50000      mov.l   #byte_D5E9, r5  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF09B01  5851              movu.b  [r5], r1
  FFF09B03  EF94              mov.l   r9, r4
  FFF09B05  EF72              mov.l   r7, r2
  FFF09B07  EF63              mov.l   r6, r3
  FFF09B09  052F0E01          bsr.a   sub_FFF1A938  ; XREF OUT: 0xFFF1A938:sub_FFF1A938
  FFF09B0D  6608              mov.l   #0, r8
loc_FFF09B0F:
  ; XREF IN: 0xFFF09AC2(Code_Near_Jump), 0xFFF09AF9(Code_Near_Jump)
  FFF09B0F  EF81              mov.l   r8, r1
  FFF09B11  3F6904            rtsd    #10h, r6-r9

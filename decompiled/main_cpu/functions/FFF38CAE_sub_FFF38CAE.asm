; ============================================================================
; Function: sub_FFF38CAE
; Address:  0xFFF38CAE - 0xFFF38D0B (size=93 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38CAE:
  ; XREF IN: 0xFFF8121C(Data_Offset)
  FFF38CAE  6E67              pushm   r6-r7
  FFF38CB0  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF38CB6  EF17              mov.l   r1, r7
  FFF38CB8  6616              mov.l   #1, r6
  FFF38CBA  F457              btst    #7, [r5].b
  FFF38CBC  2019              beq.b   loc_FFF38CD5  ; XREF OUT: 0xFFF38CD5:loc_FFF38CD5
  FFF38CBE  051F4AFE          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF38CC2  6151              cmp     #5, r1
  FFF38CC4  2111              bne.b   loc_FFF38CD5  ; XREF OUT: 0xFFF38CD5:loc_FFF38CD5
  FFF38CC6  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF38CCC  F5564A            btst    #6, 4Ah[r5].b
  FFF38CCF  16                beq.s   loc_FFF38CD5  ; XREF OUT: 0xFFF38CD5:loc_FFF38CD5
  FFF38CD0  F5574A            btst    #7, 4Ah[r5].b
  FFF38CD3  2020              beq.b   loc_FFF38CF3  ; XREF OUT: 0xFFF38CF3:loc_FFF38CF3
loc_FFF38CD5:
  ; XREF IN: 0xFFF38CBC(Code_Near_Jump), 0xFFF38CC4(Code_Near_Jump), 0xFFF38CCF(Code_Near_Jump)
  FFF38CD5  05F3E0FF          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF38CD9  6101              cmp     #0, r1
  FFF38CDB  201F              beq.b   loc_FFF38CFA  ; XREF OUT: 0xFFF38CFA:loc_FFF38CFA
  FFF38CDD  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF38CE3  59544B            movu.b  4Bh[r5], r4
  FFF38CE6  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF38CEC  5C53              movu.w  [r5], r3
  FFF38CEE  6213              add     #1, r3
  FFF38CF0  4734              cmp     r3, r4
  FFF38CF2  18                bne.s   loc_FFF38CFA  ; XREF OUT: 0xFFF38CFA:loc_FFF38CFA
loc_FFF38CF3:
  ; XREF IN: 0xFFF38CD3(Code_Near_Jump)
  FFF38CF3  6606              mov.l   #0, r6
  FFF38CF5  F87402            mov.b   #2, [r7]
  FFF38CF8  2E0E              bra.b   loc_FFF38D06  ; XREF OUT: 0xFFF38D06:loc_FFF38D06
loc_FFF38CFA:
  ; XREF IN: 0xFFF38CDB(Code_Near_Jump), 0xFFF38CF2(Code_Near_Jump)
  FFF38CFA  FB129B8CF3FF      mov.l   #sub_FFF38C9B, r1  ; XREF OUT: 0xFFF38C9B:sub_FFF38C9B
  FFF38D00  395CE8            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38D03  F87401            mov.b   #1, [r7]
loc_FFF38D06:
  ; XREF IN: 0xFFF38CF8(Code_Near_Jump)
  FFF38D06  EF61              mov.l   r6, r1
  FFF38D08  3F6702            rtsd    #8, r6-r7

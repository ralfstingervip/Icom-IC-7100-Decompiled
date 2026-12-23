; ============================================================================
; Function: sub_FFF378AF
; Address:  0xFFF378AF - 0xFFF37937 (size=136 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3799A (sub_FFF3799A) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF373A9 (sub_FFF373A9) [Code_Near_Call]
; ============================================================================

sub_FFF378AF:
  ; XREF IN: 0xFFF3799A(Code_Near_Jump), 0xFFF7FEA0(Data_Offset), 0xFFF7FED0(Data_Offset), 0xFFF7FF00(Data_Offset), 0xFFF7FF30(Data_Offset), 0xFFF7FF60(Data_Offset), 0xFFF7FF90(Data_Offset), 0xFFF7FFC0(Data_Offset), ... (+7)
  FFF378AF  6E67              pushm   r6-r7
  FFF378B1  6040              sub     #4, sp
  FFF378B3  F80402            mov.b   #2, 4+var_4[sp]
  FFF378B6  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF378BC  5845              movu.b  [r4], r5
  FFF378BE  FB7204FEF7FF      mov.l   #unk_FFF7FE04, r7  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF378C4  751530            mul     #30h, r5 ; '0'
  FFF378C7  FF2275            add     r7, r5, r2
  FFF378CA  AAAB              mov.l   2Ch[r2], r3
  FFF378CC  AA24              mov.l   20h[r2], r4
  FFF378CE  6601              mov.l   #0, r1
  FFF378D0  4843              add     [r4], r3
  FFF378D2  5836              movu.b  [r3], r6
  FFF378D4  755623            cmp     #23h, r6 ; '#'
  FFF378D7  2023              beq.b   loc_FFF378FA  ; XREF OUT: 0xFFF378FA:loc_FFF378FA
  FFF378D9  755616            cmp     #16h, r6
  FFF378DC  201E              beq.b   loc_FFF378FA  ; XREF OUT: 0xFFF378FA:loc_FFF378FA
  FFF378DE  755617            cmp     #17h, r6
  FFF378E1  2019              beq.b   loc_FFF378FA  ; XREF OUT: 0xFFF378FA:loc_FFF378FA
  FFF378E3  75562C            cmp     #2Ch, r6 ; ','
  FFF378E6  2014              beq.b   loc_FFF378FA  ; XREF OUT: 0xFFF378FA:loc_FFF378FA
  FFF378E8  75562D            cmp     #2Dh, r6 ; '-'
  FFF378EB  200F              beq.b   loc_FFF378FA  ; XREF OUT: 0xFFF378FA:loc_FFF378FA
  FFF378ED  75562E            cmp     #2Eh, r6 ; '.'
  FFF378F0  12                beq.s   loc_FFF378FA  ; XREF OUT: 0xFFF378FA:loc_FFF378FA
  FFF378F1  75562F            cmp     #2Fh, r6 ; '/'
  FFF378F4  16                beq.s   loc_FFF378FA  ; XREF OUT: 0xFFF378FA:loc_FFF378FA
  FFF378F5  75561A            cmp     #1Ah, r6
  FFF378F8  211B              bne.b   loc_FFF37913  ; XREF OUT: 0xFFF37913:loc_FFF37913
loc_FFF378FA:
  ; XREF IN: 0xFFF378D7(Code_Near_Jump), 0xFFF378DC(Code_Near_Jump), 0xFFF378E1(Code_Near_Jump), 0xFFF378E6(Code_Near_Jump), 0xFFF378EB(Code_Near_Jump), 0xFFF378F0(Code_Near_Jump), 0xFFF378F4(Code_Near_Jump)
  FFF378FA  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF37900  F457              btst    #7, [r5].b
  FFF37902  1D                bne.s   loc_FFF37907  ; XREF OUT: 0xFFF37907:loc_FFF37907
  FFF37903  F456              btst    #6, [r5].b
  FFF37905  200E              beq.b   loc_FFF37913  ; XREF OUT: 0xFFF37913:loc_FFF37913
loc_FFF37907:
  ; XREF IN: 0xFFF37902(Code_Near_Jump)
  FFF37907  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF3790D  F9449501          mov.b   #1, 95h[r4]
  FFF37911  2E21              bra.b   loc_FFF37932  ; XREF OUT: 0xFFF37932:loc_FFF37932
loc_FFF37913:
  ; XREF IN: 0xFFF378F8(Code_Near_Jump), 0xFFF37905(Code_Near_Jump)
  FFF37913  EF65              mov.l   r6, r5
  FFF37915  751530            mul     #30h, r5 ; '0'
  FFF37918  4B57              add     r5, r7
  FFF3791A  A8F5              mov.l   8[r7], r5
  FFF3791C  6105              cmp     #0, r5
  FFF3791E  15                beq.s   loc_FFF37923  ; XREF OUT: 0xFFF37923:loc_FFF37923
  FFF3791F  EF01              mov.l   sp, r1
  FFF37921  7F15              jsr     r5
loc_FFF37923:
  ; XREF IN: 0xFFF3791E(Code_Near_Jump)
  FFF37923  6101              cmp     #0, r1
  FFF37925  210D              bne.b   loc_FFF37932  ; XREF OUT: 0xFFF37932:loc_FFF37932
  FFF37927  F5771C            btst    #7, 1Ch[r7].b
  FFF3792A  10                beq.s   loc_FFF37932  ; XREF OUT: 0xFFF37932:loc_FFF37932
  FFF3792B  EF61              mov.l   r6, r1
  FFF3792D  397CFA            bsr.w   sub_FFF373A9  ; XREF OUT: 0xFFF373A9:sub_FFF373A9
  FFF37930  C301              mov.b   r1, 4+var_4[sp]
loc_FFF37932:
  ; XREF IN: 0xFFF37911(Code_Near_Jump), 0xFFF37925(Code_Near_Jump), 0xFFF3792A(Code_Near_Jump)
  FFF37932  5801              movu.b  4+var_4[sp], r1
  FFF37934  3F6703            rtsd    #0Ch, r6-r7

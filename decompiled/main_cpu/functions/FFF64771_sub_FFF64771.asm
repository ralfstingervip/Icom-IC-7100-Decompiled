; ============================================================================
; Function: sub_FFF64771
; Address:  0xFFF64771 - 0xFFF647EA (size=121 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF646F6 (sub_FFF646A8) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF62879 (sub_FFF62879) [Code_Near_Call]
;   -> 0xFFF62B00 (sub_FFF62B00) [Code_Near_Call]
;   -> 0xFFF628F9 (sub_FFF628F9) [Code_Near_Call]
; ============================================================================

sub_FFF64771:
  ; XREF IN: 0xFFF646F6(Code_Near_Call)
  FFF64771  6E67              pushm   r6-r7
  FFF64773  6040              sub     #4, sp
  FFF64775  FBF286180100      mov.l   #byte_11886, r15  ; XREF OUT: 0x00011886:byte_11886
  FFF6477B  58F5              movu.b  [r15], r5
  FFF6477D  EF27              mov.l   r2, r7
  FFF6477F  EF16              mov.l   r1, r6
  FFF64781  F809FFFF          mov.w   #-1, 4+var_4[sp]
  FFF64785  6105              cmp     #0, r5
  FFF64787  2132              bne.b   loc_FFF647B9  ; XREF OUT: 0xFFF647B9:loc_FFF647B9
  FFF64789  FB421C78F8FF      mov.l   #unk_FFF8781C, r4  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF6478F  AB4D              mov.l   34h[r4], r5
  FFF64791  FB427E880000      mov.l   #byte_887E, r4  ; XREF OUT: 0x0000887E:byte_887E
  FFF64797  5C43              movu.w  [r4], r3
  FFF64799  FB1254180100      mov.l   #byte_11854, r1  ; XREF OUT: 0x00011854:byte_11854
  FFF6479F  6C33              shll    #3, r3
  FFF647A1  4B35              add     r3, r5
  FFF647A3  EC53              mov.l   [r5], r3
  FFF647A5  EF62              mov.l   r6, r2
  FFF647A7  39D2E0            bsr.w   sub_FFF62879  ; XREF OUT: 0xFFF62879:sub_FFF62879
  FFF647AA  C371              mov.b   r1, [r7]
  FFF647AC  6101              cmp     #0, r1
  FFF647AE  2139              bne.b   loc_FFF647E7  ; XREF OUT: 0xFFF647E7:loc_FFF647E7
  FFF647B0  FBF286180100      mov.l   #byte_11886, r15  ; XREF OUT: 0x00011886:byte_11886
  FFF647B6  F8F401            mov.b   #1, [r15]
loc_FFF647B9:
  ; XREF IN: 0xFFF64787(Code_Near_Jump)
  FFF647B9  FB4287180100      mov.l   #byte_11887, r4  ; XREF OUT: 0x00011887:byte_11887
  FFF647BF  5845              movu.b  [r4], r5
  FFF647C1  EC61              mov.l   [r6], r1
  FFF647C3  EF02              mov.l   sp, r2
  FFF647C5  6115              cmp     #1, r5
  FFF647C7  1F                bne.s   loc_FFF647CE  ; XREF OUT: 0xFFF647CE:loc_FFF647CE
  FFF647C8  6603              mov.l   #0, r3
  FFF647CA  3936E3            bsr.w   sub_FFF62B00  ; XREF OUT: 0xFFF62B00:sub_FFF62B00
  FFF647CD  0C                bra.s   loc_FFF647D1  ; XREF OUT: 0xFFF647D1:loc_FFF647D1
loc_FFF647CE:
  ; XREF IN: 0xFFF647C7(Code_Near_Jump)
  FFF647CE  392BE1            bsr.w   sub_FFF628F9  ; XREF OUT: 0xFFF628F9:sub_FFF628F9
loc_FFF647D1:
  ; XREF IN: 0xFFF647CD(Code_Near_Jump)
  FFF647D1  FB42E8180000      mov.l   #byte_18E8, r4  ; XREF OUT: 0x000018E8:byte_18E8
  FFF647D7  EC45              mov.l   [r4], r5
  FFF647D9  FB42BE180100      mov.l   #byte_118BE, r4  ; XREF OUT: 0x000118BE:byte_118BE
  FFF647DF  D005              mov.w   4+var_4[sp], [r5]
  FFF647E1  F84400            mov.b   #0, [r4]
  FFF647E4  F87400            mov.b   #0, [r7]
loc_FFF647E7:
  ; XREF IN: 0xFFF647AE(Code_Near_Jump)
  FFF647E7  3F6703            rtsd    #0Ch, r6-r7

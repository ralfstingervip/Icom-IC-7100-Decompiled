; ============================================================================
; Function: sub_FFF2D0AE
; Address:  0xFFF2D0AE - 0xFFF2D10F (size=97 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF17B85 (sub_FFF17B85) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF2D037 (sub_FFF2D037) [Code_Near_Call]
; ============================================================================

sub_FFF2D0AE:
  ; XREF IN: 0xFFF85C20(Data_Offset), 0xFFF85C44(Data_Offset), 0xFFF85D88(Data_Offset), 0xFFF85DAC(Data_Offset)
  FFF2D0AE  6E69              pushm   r6-r9
  FFF2D0B0  FB3252B10000      mov.l   #byte_B152, r3  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D0B6  5834              movu.b  [r3], r4
  FFF2D0B8  FB72585BF8FF      mov.l   #unk_FFF85B58, r7  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D0BE  EF45              mov.l   r4, r5
  FFF2D0C0  751524            mul     #24h, r5 ; '$'
  FFF2D0C3  EF29              mov.l   r2, r9
  FFF2D0C5  EF18              mov.l   r1, r8
  FFF2D0C7  4B57              add     r5, r7
  FFF2D0C9  6154              cmp     #5, r4
  FFF2D0CB  17                beq.s   loc_FFF2D0D2  ; XREF OUT: 0xFFF2D0D2:loc_FFF2D0D2
  FFF2D0CC  6164              cmp     #6, r4
  FFF2D0CE  200E              beq.b   loc_FFF2D0DC  ; XREF OUT: 0xFFF2D0DC:loc_FFF2D0DC
  FFF2D0D0  2E1C              bra.b   loc_FFF2D0EC  ; XREF OUT: 0xFFF2D0EC:loc_FFF2D0EC
loc_FFF2D0D2:
  ; XREF IN: 0xFFF2D0CB(Code_Near_Jump)
  FFF2D0D2  B039              movu.b  1[r3], r1
  FFF2D0D4  05B1AAFE          bsr.a   sub_FFF17B85  ; XREF OUT: 0xFFF17B85:sub_FFF17B85
  FFF2D0D8  EF16              mov.l   r1, r6
  FFF2D0DA  2E14              bra.b   loc_FFF2D0EE  ; XREF OUT: 0xFFF2D0EE:loc_FFF2D0EE
loc_FFF2D0DC:
  ; XREF IN: 0xFFF2D0CE(Code_Near_Jump)
  FFF2D0DC  B03D              movu.b  1[r3], r5
  FFF2D0DE  FB628ED10000      mov.l   #byte_D18E, r6  ; XREF OUT: 0x0000D18E:byte_D18E
  FFF2D0E4  6015              sub     #1, r5
  FFF2D0E6  751546            mul     #46h, r5 ; 'F'
  FFF2D0E9  4B56              add     r5, r6
  FFF2D0EB  0B                bra.s   loc_FFF2D0EE  ; XREF OUT: 0xFFF2D0EE:loc_FFF2D0EE
loc_FFF2D0EC:
  ; XREF IN: 0xFFF2D0D0(Code_Near_Jump)
  FFF2D0EC  EC76              mov.l   [r7], r6
loc_FFF2D0EE:
  ; XREF IN: 0xFFF2D0DA(Code_Near_Jump), 0xFFF2D0EB(Code_Near_Jump)
  FFF2D0EE  B173              movu.b  4[r7], r3
  FFF2D0F0  EF81              mov.l   r8, r1
  FFF2D0F2  EF62              mov.l   r6, r2
  FFF2D0F4  0507E504          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2D0F8  6101              cmp     #0, r1
  FFF2D0FA  200D              beq.b   loc_FFF2D107  ; XREF OUT: 0xFFF2D107:loc_FFF2D107
  FFF2D0FC  B173              movu.b  4[r7], r3
  FFF2D0FE  EF82              mov.l   r8, r2
  FFF2D100  EF61              mov.l   r6, r1
  FFF2D102  7F8F              smovf
  FFF2D104  3933FF            bsr.w   sub_FFF2D037  ; XREF OUT: 0xFFF2D037:sub_FFF2D037
loc_FFF2D107:
  ; XREF IN: 0xFFF2D0FA(Code_Near_Jump)
  FFF2D107  F89404            mov.b   #4, [r9]
  FFF2D10A  6611              mov.l   #1, r1
  FFF2D10C  3F6904            rtsd    #10h, r6-r9

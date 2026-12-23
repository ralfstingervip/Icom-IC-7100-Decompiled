; ============================================================================
; Function: sub_FFF2D8AE
; Address:  0xFFF2D8AE - 0xFFF2D8EB (size=61 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2D54C (sub_FFF2D54C) [Code_Near_Call]
; ============================================================================

sub_FFF2D8AE:
  ; XREF IN: 0xFFF85D44(Data_Offset)
  FFF2D8AE  6E67              pushm   r6-r7
  FFF2D8B0  6080              sub     #8, sp
  FFF2D8B2  EF47              mov.l   r4, r7
  FFF2D8B4  EF12              mov.l   r1, r2
  FFF2D8B6  E303              mov.l   r3, 8+var_8[sp]
  FFF2D8B8  C303              mov.b   r3, 8+var_8[sp]
  FFF2D8BA  F84404            mov.b   #4, [r4]
  FFF2D8BD  EF03              mov.l   sp, r3
  FFF2D8BF  710104            add     #8+var_4, sp, r1
  FFF2D8C2  6614              mov.l   #1, r4
  FFF2D8C4  3988FC            bsr.w   sub_FFF2D54C  ; XREF OUT: 0xFFF2D54C:sub_FFF2D54C
  FFF2D8C7  A80D              mov.l   8+var_4[sp], r5
  FFF2D8C9  6606              mov.l   #0, r6
  FFF2D8CB  7405FFFFFF7F      cmp     #7FFFFFFFh, r5
  FFF2D8D1  2015              beq.b   loc_FFF2D8E6  ; XREF OUT: 0xFFF2D8E6:loc_FFF2D8E6
  FFF2D8D3  77056CFEFA        cmp     #-50194h, r5
  FFF2D8D8  2909              blt.b   loc_FFF2D8E1  ; XREF OUT: 0xFFF2D8E1:loc_FFF2D8E1
  FFF2D8DA  7705940105        cmp     #50194h, r5
  FFF2D8DF  2B07              ble.b   loc_FFF2D8E6  ; XREF OUT: 0xFFF2D8E6:loc_FFF2D8E6
loc_FFF2D8E1:
  ; XREF IN: 0xFFF2D8D8(Code_Near_Jump)
  FFF2D8E1  6616              mov.l   #1, r6
  FFF2D8E3  F87402            mov.b   #2, [r7]
loc_FFF2D8E6:
  ; XREF IN: 0xFFF2D8D1(Code_Near_Jump), 0xFFF2D8DF(Code_Near_Jump)
  FFF2D8E6  EF61              mov.l   r6, r1
  FFF2D8E8  3F6704            rtsd    #10h, r6-r7

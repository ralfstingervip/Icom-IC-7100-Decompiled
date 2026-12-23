; ============================================================================
; Function: sub_FFF26CE8
; Address:  0xFFF26CE8 - 0xFFF26D29 (size=65 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
;   -> 0xFFF26C04 (sub_FFF26C04) [Code_Near_Call]
; ============================================================================

sub_FFF26CE8:
  ; XREF IN: 0xFFF846BC(Data_Offset)
  FFF26CE8  6E67              pushm   r6-r7
  FFF26CEA  6040              sub     #4, sp
  FFF26CEC  EC15              mov.l   [r1], r5
  FFF26CEE  EF16              mov.l   r1, r6
  FFF26CF0  5852              movu.b  [r5], r2
  FFF26CF2  EF01              mov.l   sp, r1
  FFF26CF4  FB72B8B20000      mov.l   #byte_B2B8, r7  ; XREF OUT: 0x0000B2B8:byte_B2B8
  FFF26CFA  05E83CFF          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF26CFE  EF71              mov.l   r7, r1
  FFF26D00  66A3              mov.l   #0Ah, r3
  FFF26D02  754220            mov.l   #20h, r2 ; ' '
  FFF26D05  7F88              sstr.b
  FFF26D07  6040              sub     #4, sp
  FFF26D09  3C0206            mov.b   #6, 8+var_6[sp]
  FFF26D0C  F8090101          mov.w   #101h, 8+var_8[sp]
  FFF26D10  EF72              mov.l   r7, r2
  FFF26D12  710104            add     #8+var_4, sp, r1
  FFF26D15  6624              mov.l   #2, r4
  FFF26D17  6603              mov.l   #0, r3
  FFF26D19  392BE3            bsr.w   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF26D1C  6240              add     #4, sp
  FFF26D1E  3C7464            mov.b   #64h, 4[r7] ; 'd'
  FFF26D21  EF61              mov.l   r6, r1
  FFF26D23  39E1FE            bsr.w   sub_FFF26C04  ; XREF OUT: 0xFFF26C04:sub_FFF26C04
  FFF26D26  3F6703            rtsd    #0Ch, r6-r7

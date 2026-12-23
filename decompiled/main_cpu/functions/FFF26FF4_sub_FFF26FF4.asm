; ============================================================================
; Function: sub_FFF26FF4
; Address:  0xFFF26FF4 - 0xFFF27052 (size=94 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF26BB9 (sub_FFF26BB9) [Code_Near_Call]
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
;   -> 0xFFF26F4D (sub_FFF26F4D) [Code_Near_Call]
; ============================================================================

sub_FFF26FF4:
  ; XREF IN: 0xFFF848CC(Data_Offset)
  FFF26FF4  6040              sub     #4, sp
  FFF26FF6  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF26FFC  F944F401          mov.b   #1, 0F4h[r4]
  FFF27000  6040              sub     #4, sp
  FFF27002  FB5210C10000      mov.l   #byte_C110, r5  ; XREF OUT: 0x0000C110:byte_C110
  FFF27008  5853              movu.b  [r5], r3
  FFF2700A  F804FF            mov.b   #-1, 8+var_8[sp]
  FFF2700D  FB12E5B20000      mov.l   #byte_B2E5, r1  ; XREF OUT: 0x0000B2E5:byte_B2E5
  FFF27013  6604              mov.l   #0, r4
  FFF27015  754223            mov.l   #23h, r2 ; '#'
  FFF27018  39A1FB            bsr.w   sub_FFF26BB9  ; XREF OUT: 0xFFF26BB9:sub_FFF26BB9
  FFF2701B  6240              add     #4, sp
  FFF2701D  FB5210C10000      mov.l   #byte_C110, r5  ; XREF OUT: 0x0000C110:byte_C110
  FFF27023  5855              movu.b  [r5], r5
  FFF27025  EF01              mov.l   sp, r1
  FFF27027  751564            mul     #64h, r5 ; 'd'
  FFF2702A  FD7895FF00        divu    #0FFh, r5
  FFF2702F  5B52              movu.b  r5, r2
  FFF27031  05B139FF          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF27035  6040              sub     #4, sp
  FFF27037  F8090201          mov.w   #102h, 8+var_8[sp]
  FFF2703B  FB22E6B20000      mov.l   #byte_B2E6, r2  ; XREF OUT: 0x0000B2E6:byte_B2E6
  FFF27041  710104            add     #8+var_4, sp, r1
  FFF27044  6634              mov.l   #3, r4
  FFF27046  6603              mov.l   #0, r3
  FFF27048  3936E0            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF2704B  6240              add     #4, sp
  FFF2704D  3900FF            bsr.w   sub_FFF26F4D  ; XREF OUT: 0xFFF26F4D:sub_FFF26F4D
  FFF27050  6701              rtsd    #1

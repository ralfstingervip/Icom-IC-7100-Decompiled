; ============================================================================
; Function: sub_FFF6A9F6
; Address:  0xFFF6A9F6 - 0xFFF6AA19 (size=35 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF10F1C (sub_FFF10F1C) [Code_Near_Call]
;   -> 0xFFF6A9A6 (sub_FFF6A9A6) [Code_Near_Call]
; ============================================================================

sub_FFF6A9F6:
  ; XREF IN: 0xFFF6AF0F(Data_Offset), 0xFFF6AF37(Data_Offset), 0xFFF6AFA3(Data_Offset)
  FFF6A9F6  6E67              pushm   r6-r7
  FFF6A9F8  EF17              mov.l   r1, r7
  FFF6A9FA  052265FA          bsr.a   sub_FFF10F1C  ; XREF OUT: 0xFFF10F1C:sub_FFF10F1C
  FFF6A9FE  6626              mov.l   #2, r6
  FFF6AA00  6101              cmp     #0, r1
  FFF6AA02  2110              bne.b   loc_FFF6AA12  ; XREF OUT: 0xFFF6AA12:loc_FFF6AA12
  FFF6AA04  FB42C48A0000      mov.l   #byte_8AC4, r4  ; XREF OUT: 0x00008AC4:byte_8AC4
  FFF6AA0A  F84400            mov.b   #0, [r4]
  FFF6AA0D  3999FF            bsr.w   sub_FFF6A9A6  ; XREF OUT: 0xFFF6A9A6:sub_FFF6A9A6
  FFF6AA10  6646              mov.l   #4, r6
loc_FFF6AA12:
  ; XREF IN: 0xFFF6AA02(Code_Near_Jump)
  FFF6AA12  C077              mov.b   [r7], [r7]
  FFF6AA14  EF61              mov.l   r6, r1
  FFF6AA16  3F6702            rtsd    #8, r6-r7

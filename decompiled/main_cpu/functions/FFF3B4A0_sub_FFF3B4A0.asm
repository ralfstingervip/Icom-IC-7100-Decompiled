; ============================================================================
; Function: sub_FFF3B4A0
; Address:  0xFFF3B4A0 - 0xFFF3B4ED (size=77 bytes, chunks=1)
; Callees (8):
;   -> 0xFFF4FA11 (sub_FFF4FA11) [Code_Near_Call]
;   -> 0xFFF4FA47 (sub_FFF4FA47) [Code_Near_Call]
;   -> 0xFFF4BC48 (sub_FFF4BC48) [Code_Near_Call]
;   -> 0xFFF4C5BE (sub_FFF4C5BE) [Code_Near_Call]
;   -> 0xFFF4BE1B (sub_FFF4BE1B) [Code_Near_Call]
;   -> 0xFFF4C5C8 (sub_FFF4C5C8) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF3B4A0:
  ; XREF IN: 0xFFF86B50(Data_Offset)
  FFF3B4A0  6080              sub     #8, sp
  FFF3B4A2  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B4A8  5845              movu.b  [r4], r5
  FFF3B4AA  6105              cmp     #0, r5
  FFF3B4AC  2117              bne.b   loc_FFF3B4C3  ; XREF OUT: 0xFFF3B4C3:loc_FFF3B4C3
  FFF3B4AE  05634501          bsr.a   sub_FFF4FA11  ; XREF OUT: 0xFFF4FA11:sub_FFF4FA11
  FFF3B4B2  E301              mov.l   r1, 8+var_8[sp]
  FFF3B4B4  05934501          bsr.a   sub_FFF4FA47  ; XREF OUT: 0xFFF4FA47:sub_FFF4FA47
  FFF3B4B8  710204            add     #8+var_4, sp, r2
  FFF3B4BB  E321              mov.l   r1, [r2]
  FFF3B4BD  EF01              mov.l   sp, r1
  FFF3B4BF  05890701          bsr.a   sub_FFF4BC48  ; XREF OUT: 0xFFF4BC48:sub_FFF4BC48
loc_FFF3B4C3:
  ; XREF IN: 0xFFF3B4AC(Code_Near_Jump)
  FFF3B4C3  05FB1001          bsr.a   sub_FFF4C5BE  ; XREF OUT: 0xFFF4C5BE:sub_FFF4C5BE
  FFF3B4C7  05540901          bsr.a   sub_FFF4BE1B  ; XREF OUT: 0xFFF4BE1B:sub_FFF4BE1B
  FFF3B4CB  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B4D1  D351              mov.w   r1, [r5]
  FFF3B4D3  05F51001          bsr.a   sub_FFF4C5C8  ; XREF OUT: 0xFFF4C5C8:sub_FFF4C5C8
  FFF3B4D7  6011              sub     #1, r1
  FFF3B4D9  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B4DF  D341              mov.w   r1, [r4]
  FFF3B4E1  6611              mov.l   #1, r1
  FFF3B4E3  05CA03FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B4E7  05FE3EFD          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF3B4EB  6702              rtsd    #2

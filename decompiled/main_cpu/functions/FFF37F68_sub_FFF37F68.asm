; ============================================================================
; Function: sub_FFF37F68
; Address:  0xFFF37F68 - 0xFFF37F9A (size=50 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4DB72 (sub_FFF4DB72) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF37F68:
  ; XREF IN: 0xFFF80230(Data_Offset)
  FFF37F68  7EA6              push.l  r6
  FFF37F6A  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37F70  5844              movu.b  [r4], r4
  FFF37F72  FB5224FEF7FF      mov.l   #unk_FFF7FE24, r5  ; XREF OUT: 0xFFF7FE24:unk_FFF7FE24
  FFF37F78  751430            mul     #30h, r4 ; '0'
  FFF37F7B  4B45              add     r4, r5
  FFF37F7D  EC54              mov.l   [r5], r4
  FFF37F7F  6626              mov.l   #2, r6
  FFF37F81  5841              movu.b  [r4], r1
  FFF37F83  05EF5B01          bsr.a   sub_FFF4DB72  ; XREF OUT: 0xFFF4DB72:sub_FFF4DB72
  FFF37F87  6101              cmp     #0, r1
  FFF37F89  1B                bne.s   loc_FFF37F8C  ; XREF OUT: 0xFFF37F8C:loc_FFF37F8C
  FFF37F8A  6646              mov.l   #4, r6
loc_FFF37F8C:
  ; XREF IN: 0xFFF37F89(Code_Near_Jump)
  FFF37F8C  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF37F92  39CAF5            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF37F95  EF61              mov.l   r6, r1
  FFF37F97  3F6601            rtsd    #4, r6-r6

; ============================================================================
; Function: sub_FFF23B50
; Address:  0xFFF23B50 - 0xFFF23B7A (size=42 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF3EF52 (sub_FFF3EF52) [Code_Near_Call]
;   -> 0xFFF435B5 (sub_FFF435B5) [Code_Near_Call]
;   -> 0xFFF3EFFB (sub_FFF3EFFB) [Code_Near_Call]
; ============================================================================

sub_FFF23B50:
  ; XREF IN: 0xFFF7F944(Data_Offset)
  FFF23B50  7EA6              push.l  r6
  FFF23B52  0500B401          bsr.a   sub_FFF3EF52  ; XREF OUT: 0xFFF3EF52:sub_FFF3EF52
  FFF23B56  6626              mov.l   #2, r6
  FFF23B58  6101              cmp     #0, r1
  FFF23B5A  211B              bne.b   loc_FFF23B75  ; XREF OUT: 0xFFF23B75:loc_FFF23B75
  FFF23B5C  0559FA01          bsr.a   sub_FFF435B5  ; XREF OUT: 0xFFF435B5:sub_FFF435B5
  FFF23B60  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF23B66  5A45B105          movu.b  5B1h[r4], r5
  FFF23B6A  6105              cmp     #0, r5
  FFF23B6C  1F                bne.s   loc_FFF23B73  ; XREF OUT: 0xFFF23B73:loc_FFF23B73
  FFF23B6D  6611              mov.l   #1, r1
  FFF23B6F  058CB401          bsr.a   sub_FFF3EFFB  ; XREF OUT: 0xFFF3EFFB:sub_FFF3EFFB
loc_FFF23B73:
  ; XREF IN: 0xFFF23B6C(Code_Near_Jump)
  FFF23B73  6616              mov.l   #1, r6
loc_FFF23B75:
  ; XREF IN: 0xFFF23B5A(Code_Near_Jump)
  FFF23B75  EF61              mov.l   r6, r1
  FFF23B77  3F6601            rtsd    #4, r6-r6

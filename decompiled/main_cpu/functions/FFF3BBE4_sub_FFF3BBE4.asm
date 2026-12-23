; ============================================================================
; Function: sub_FFF3BBE4
; Address:  0xFFF3BBE4 - 0xFFF3BC1F (size=59 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF2B194 (sub_FFF2B194) [Code_Near_Call]
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3BBE4:
  ; XREF IN: 0xFFF862B0(Data_Offset)
  FFF3BBE4  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3BBEA  5845              movu.b  [r4], r5
  FFF3BBEC  6105              cmp     #0, r5
  FFF3BBEE  210E              bne.b   loc_FFF3BBFC  ; XREF OUT: 0xFFF3BBFC:loc_FFF3BBFC
  FFF3BBF0  05A4F5FE          bsr.a   sub_FFF2B194  ; XREF OUT: 0xFFF2B194:sub_FFF2B194
  FFF3BBF4  6011              sub     #1, r1
  FFF3BBF6  5F11              movu.w  r1, r1
  FFF3BBF8  0583FCFE          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
loc_FFF3BBFC:
  ; XREF IN: 0xFFF3BBEE(Code_Near_Jump)
  FFF3BBFC  FB52B8C40000      mov.l   #byte_C4B8, r5  ; XREF OUT: 0x0000C4B8:byte_C4B8
  FFF3BC02  B9D4              movu.w  0Ch[r5], r4
  FFF3BC04  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3BC0A  D354              mov.w   r4, [r5]
  FFF3BC0C  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3BC12  F8456C            mov.w   #6Ch, [r4] ; 'l'
  FFF3BC15  6611              mov.l   #1, r1
  FFF3BC17  0596FCFE          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3BC1B  04CA37FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5

; ============================================================================
; Function: sub_FFF3BC8B
; Address:  0xFFF3BC8B - 0xFFF3BCC8 (size=61 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF34ABE (sub_FFF34ABE) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3BC8B:
  ; XREF IN: 0xFFF86EC8(Data_Offset)
  FFF3BC8B  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3BC91  5845              movu.b  [r4], r5
  FFF3BC93  6105              cmp     #0, r5
  FFF3BC95  1F                bne.s   loc_FFF3BC9C  ; XREF OUT: 0xFFF3BC9C:loc_FFF3BC9C
  FFF3BC96  6601              mov.l   #0, r1
  FFF3BC98  05E3FBFE          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
loc_FFF3BC9C:
  ; XREF IN: 0xFFF3BC95(Code_Near_Jump)
  FFF3BC9C  FB52B8C40000      mov.l   #byte_C4B8, r5  ; XREF OUT: 0x0000C4B8:byte_C4B8
  FFF3BCA2  5D54B4            movu.w  168h[r5], r4
  FFF3BCA5  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3BCAB  D354              mov.w   r4, [r5]
  FFF3BCAD  75415A            mov.l   #5Ah, r1 ; 'Z'
  FFF3BCB0  050E8EFF          bsr.a   sub_FFF34ABE  ; XREF OUT: 0xFFF34ABE:sub_FFF34ABE
  FFF3BCB4  6011              sub     #1, r1
  FFF3BCB6  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3BCBC  D341              mov.w   r1, [r4]
  FFF3BCBE  6611              mov.l   #1, r1
  FFF3BCC0  05EDFBFE          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3BCC4  042137FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5

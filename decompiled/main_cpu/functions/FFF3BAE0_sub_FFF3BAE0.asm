; ============================================================================
; Function: sub_FFF3BAE0
; Address:  0xFFF3BAE0 - 0xFFF3BB16 (size=54 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF2C53B (sub_FFF2C53B) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Jump]
; ============================================================================

sub_FFF3BAE0:
  ; XREF IN: 0xFFF868F8(Data_Offset)
  FFF3BAE0  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3BAE6  5845              movu.b  [r4], r5
  FFF3BAE8  6105              cmp     #0, r5
  FFF3BAEA  210C              bne.b   loc_FFF3BAF6  ; XREF OUT: 0xFFF3BAF6:loc_FFF3BAF6
  FFF3BAEC  6601              mov.l   #0, r1
  FFF3BAEE  058DFDFE          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
  FFF3BAF2  05490AFF          bsr.a   sub_FFF2C53B  ; XREF OUT: 0xFFF2C53B:sub_FFF2C53B
loc_FFF3BAF6:
  ; XREF IN: 0xFFF3BAEA(Code_Near_Jump)
  FFF3BAF6  FB52B8C40000      mov.l   #byte_C4B8, r5  ; XREF OUT: 0x0000C4B8:byte_C4B8
  FFF3BAFC  5D547A            movu.w  0F4h[r5], r4
  FFF3BAFF  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3BB05  D354              mov.w   r4, [r5]
  FFF3BB07  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3BB0D  F8451D            mov.w   #1Dh, [r4]
  FFF3BB10  6611              mov.l   #1, r1
  FFF3BB12  049BFDFE          bra.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD

; ============================================================================
; Function: sub_FFF3B4ED
; Address:  0xFFF3B4ED - 0xFFF3B52D (size=64 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF4BD49 (sub_FFF4BD49) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B4ED:
  ; XREF IN: 0xFFF86B68(Data_Offset), 0xFFF86DF0(Data_Offset)
  FFF3B4ED  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B4F3  5845              movu.b  [r4], r5
  FFF3B4F5  6105              cmp     #0, r5
  FFF3B4F7  2112              bne.b   loc_FFF3B509  ; XREF OUT: 0xFFF3B509:loc_FFF3B509
  FFF3B4F9  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF3B4FF  B049              movu.b  1[r4], r1
  FFF3B501  057A03FF          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
  FFF3B505  05440801          bsr.a   sub_FFF4BD49  ; XREF OUT: 0xFFF4BD49:sub_FFF4BD49
loc_FFF3B509:
  ; XREF IN: 0xFFF3B4F7(Code_Near_Jump)
  FFF3B509  FB52B8C40000      mov.l   #byte_C4B8, r5  ; XREF OUT: 0x0000C4B8:byte_C4B8
  FFF3B50F  5D5492            movu.w  124h[r5], r4
  FFF3B512  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B518  D354              mov.w   r4, [r5]
  FFF3B51A  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B520  F84505            mov.w   #5, [r4]
  FFF3B523  6611              mov.l   #1, r1
  FFF3B525  058803FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B529  04BC3EFD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5

; ============================================================================
; Function: sub_FFF3BA13
; Address:  0xFFF3BA13 - 0xFFF3BA4F (size=60 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3BA13:
  ; XREF IN: 0xFFF86E08(Data_Offset)
  FFF3BA13  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3BA19  5845              movu.b  [r4], r5
  FFF3BA1B  6105              cmp     #0, r5
  FFF3BA1D  210E              bne.b   loc_FFF3BA2B  ; XREF OUT: 0xFFF3BA2B:loc_FFF3BA2B
  FFF3BA1F  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF3BA25  5841              movu.b  [r4], r1
  FFF3BA27  0554FEFE          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
loc_FFF3BA2B:
  ; XREF IN: 0xFFF3BA1D(Code_Near_Jump)
  FFF3BA2B  FB52B8C40000      mov.l   #byte_C4B8, r5  ; XREF OUT: 0x0000C4B8:byte_C4B8
  FFF3BA31  5D54A8            movu.w  150h[r5], r4
  FFF3BA34  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3BA3A  D354              mov.w   r4, [r5]
  FFF3BA3C  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3BA42  F84505            mov.w   #5, [r4]
  FFF3BA45  6611              mov.l   #1, r1
  FFF3BA47  0566FEFE          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3BA4B  049A39FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5

; ============================================================================
; Function: sub_FFF3BC1F
; Address:  0xFFF3BC1F - 0xFFF3BC5C (size=61 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3BC1F:
  ; XREF IN: 0xFFF86880(Data_Offset)
  FFF3BC1F  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3BC25  5845              movu.b  [r4], r5
  FFF3BC27  6105              cmp     #0, r5
  FFF3BC29  210F              bne.b   loc_FFF3BC38  ; XREF OUT: 0xFFF3BC38:loc_FFF3BC38
  FFF3BC2B  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3BC31  59413E            movu.b  3Eh[r4], r1
  FFF3BC34  0547FCFE          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
loc_FFF3BC38:
  ; XREF IN: 0xFFF3BC29(Code_Near_Jump)
  FFF3BC38  FB52B8C40000      mov.l   #byte_C4B8, r5  ; XREF OUT: 0x0000C4B8:byte_C4B8
  FFF3BC3E  5D546E            movu.w  0DCh[r5], r4
  FFF3BC41  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3BC47  D354              mov.w   r4, [r5]
  FFF3BC49  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3BC4F  F8450F            mov.w   #0Fh, [r4]
  FFF3BC52  6611              mov.l   #1, r1
  FFF3BC54  0559FCFE          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3BC58  048D37FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5

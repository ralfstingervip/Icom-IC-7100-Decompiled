; ============================================================================
; Function: sub_FFF38E96
; Address:  0xFFF38E96 - 0xFFF38EBE (size=40 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF6B543 (sub_FFF6B543) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Jump]
; ============================================================================

sub_FFF38E96:
  ; XREF IN: 0xFFF38EC2(Data_Offset)
  FFF38E96  3948E5            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF38E99  FB4279AF0000      mov.l   #byte_AF79, r4  ; XREF OUT: 0x0000AF79:byte_AF79
  FFF38E9F  F84401            mov.b   #1, [r4]
  FFF38EA2  6605              mov.l   #0, r5
  FFF38EA4  FB427AAF0000      mov.l   #byte_AF7A, r4  ; XREF OUT: 0x0000AF7A:byte_AF7A
  FFF38EAA  C345              mov.b   r5, [r4]
  FFF38EAC  FB427BAF0000      mov.l   #byte_AF7B, r4  ; XREF OUT: 0x0000AF7B:byte_AF7B
  FFF38EB2  C345              mov.b   r5, [r4]
  FFF38EB4  058F2603          bsr.a   sub_FFF6B543  ; XREF OUT: 0xFFF6B543:sub_FFF6B543
  FFF38EB8  6621              mov.l   #2, r1
  FFF38EBA  049FF8FE          bra.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759

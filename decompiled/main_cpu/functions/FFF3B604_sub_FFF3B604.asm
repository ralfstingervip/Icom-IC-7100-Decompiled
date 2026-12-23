; ============================================================================
; Function: sub_FFF3B604
; Address:  0xFFF3B604 - 0xFFF3B62C (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF53274 (sub_FFF53238) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF531AF (sub_FFF531AF) [Code_Near_Call]
;   -> 0xFFF534B4 (sub_FFF534B4) [Code_Near_Call]
;   -> 0xFFF531A1 (sub_FFF531A1) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B604:
  ; XREF IN: 0xFFF53274(Code_Near_Call), 0xFFF86BC8(Data_Offset), 0xFFF86D60(Data_Offset), 0xFFF86DC0(Data_Offset)
  FFF3B604  05AB7B01          bsr.a   sub_FFF531AF  ; XREF OUT: 0xFFF531AF:sub_FFF531AF
  FFF3B608  05AC7E01          bsr.a   sub_FFF534B4  ; XREF OUT: 0xFFF534B4:sub_FFF534B4
  FFF3B60C  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B612  D351              mov.w   r1, [r5]
  FFF3B614  058D7B01          bsr.a   sub_FFF531A1  ; XREF OUT: 0xFFF531A1:sub_FFF531A1
  FFF3B618  6011              sub     #1, r1
  FFF3B61A  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B620  D341              mov.w   r1, [r4]
  FFF3B622  6611              mov.l   #1, r1
  FFF3B624  058902FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B628  04BD3DFD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5

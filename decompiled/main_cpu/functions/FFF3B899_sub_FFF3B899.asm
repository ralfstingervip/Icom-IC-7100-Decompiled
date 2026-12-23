; ============================================================================
; Function: sub_FFF3B899
; Address:  0xFFF3B899 - 0xFFF3B8C3 (size=42 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF512F7 (sub_FFF512F7) [Code_Near_Call]
;   -> 0xFFF5147E (sub_FFF5147E) [Code_Near_Call]
;   -> 0xFFF51C15 (sub_FFF51C15) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B899:
  ; XREF IN: 0xFFF86E38(Data_Offset)
  FFF3B899  055E5A01          bsr.a   sub_FFF512F7  ; XREF OUT: 0xFFF512F7:sub_FFF512F7
  FFF3B89D  FB422A340000      mov.l   #byte_342A, r4  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B8A3  5C45              movu.w  [r4], r5
  FFF3B8A5  6215              add     #1, r5
  FFF3B8A7  D345              mov.w   r5, [r4]
  FFF3B8A9  05D55B01          bsr.a   sub_FFF5147E  ; XREF OUT: 0xFFF5147E:sub_FFF5147E
  FFF3B8AD  05686301          bsr.a   sub_FFF51C15  ; XREF OUT: 0xFFF51C15:sub_FFF51C15
  FFF3B8B1  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B8B7  D351              mov.w   r1, [r5]
  FFF3B8B9  6611              mov.l   #1, r1
  FFF3B8BB  05F2FFFE          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B8BF  04263BFD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5

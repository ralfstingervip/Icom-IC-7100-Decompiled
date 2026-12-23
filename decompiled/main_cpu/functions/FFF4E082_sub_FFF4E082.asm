; ============================================================================
; Function: sub_FFF4E082
; Address:  0xFFF4E082 - 0xFFF4E096 (size=20 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4ED3E (sub_FFF4ED2A) [Code_Near_Call]
;   <- 0xFFF4ED76 (sub_FFF4ED2A) [Code_Near_Call]
;   <- 0xFFF4FB0F (sub_FFF4FAE6) [Code_Near_Call]
;   <- 0xFFF4FB24 (sub_FFF4FAE6) [Code_Near_Call]
; ============================================================================

sub_FFF4E082:
  ; XREF IN: 0xFFF4ED3E(Code_Near_Call), 0xFFF4ED76(Code_Near_Call), 0xFFF4FB0F(Code_Near_Call), 0xFFF4FB24(Code_Near_Call)
  FFF4E082  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF4E088  5855              movu.b  [r5], r5
  FFF4E08A  FB12D5D30000      mov.l   #byte_D3D5, r1  ; XREF OUT: 0x0000D3D5:byte_D3D5
  FFF4E090  751524            mul     #24h, r5 ; '$'
  FFF4E093  4B51              add     r5, r1
  FFF4E095  02                rts

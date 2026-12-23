; ============================================================================
; Function: sub_FFF3B265
; Address:  0xFFF3B265 - 0xFFF3B27E (size=25 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF6B22F (sub_FFF6B22F) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B265:
  ; XREF IN: 0xFFF869D0(Data_Offset)
  FFF3B265  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B26B  5845              movu.b  [r4], r5
  FFF3B26D  6105              cmp     #0, r5
  FFF3B26F  1D                bne.s   loc_FFF3B274  ; XREF OUT: 0xFFF3B274:loc_FFF3B274
  FFF3B270  05BFFF02          bsr.a   sub_FFF6B22F  ; XREF OUT: 0xFFF6B22F:sub_FFF6B22F
loc_FFF3B274:
  ; XREF IN: 0xFFF3B26F(Code_Near_Jump)
  FFF3B274  6601              mov.l   #0, r1
  FFF3B276  053706FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B27A  046B41FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5

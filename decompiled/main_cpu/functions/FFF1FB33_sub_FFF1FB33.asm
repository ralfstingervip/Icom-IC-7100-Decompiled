; ============================================================================
; Function: sub_FFF1FB33
; Address:  0xFFF1FB33 - 0xFFF1FB53 (size=32 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2C3FB (sub_FFF2C3FB) [Code_Near_Call]
;   -> 0xFFF2C2D2 (sub_FFF2C2D2) [Code_Near_Call]
; ============================================================================

sub_FFF1FB33:
  ; XREF IN: 0xFFF7F754(Data_Offset)
  FFF1FB33  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1FB39  5851              movu.b  [r5], r1
  FFF1FB3B  05C0C800          bsr.a   sub_FFF2C3FB  ; XREF OUT: 0xFFF2C3FB:sub_FFF2C3FB
  FFF1FB3F  6612              mov.l   #1, r2
  FFF1FB41  EF21              mov.l   r2, r1
  FFF1FB43  058FC700          bsr.a   sub_FFF2C2D2  ; XREF OUT: 0xFFF2C2D2:sub_FFF2C2D2
  FFF1FB47  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1FB4D  F456              btst    #6, [r5].b
  FFF1FB4F  FCDB10            sceq.l  r1
  FFF1FB52  02                rts

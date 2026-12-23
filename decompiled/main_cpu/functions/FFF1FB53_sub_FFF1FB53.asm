; ============================================================================
; Function: sub_FFF1FB53
; Address:  0xFFF1FB53 - 0xFFF1FB73 (size=32 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2C3FB (sub_FFF2C3FB) [Code_Near_Call]
;   -> 0xFFF2C2D2 (sub_FFF2C2D2) [Code_Near_Call]
; ============================================================================

sub_FFF1FB53:
  ; XREF IN: 0xFFF7F75C(Data_Offset)
  FFF1FB53  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1FB59  5851              movu.b  [r5], r1
  FFF1FB5B  05A0C800          bsr.a   sub_FFF2C3FB  ; XREF OUT: 0xFFF2C3FB:sub_FFF2C3FB
  FFF1FB5F  6612              mov.l   #1, r2
  FFF1FB61  6601              mov.l   #0, r1
  FFF1FB63  056FC700          bsr.a   sub_FFF2C2D2  ; XREF OUT: 0xFFF2C2D2:sub_FFF2C2D2
  FFF1FB67  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1FB6D  F456              btst    #6, [r5].b
  FFF1FB6F  FCDB10            sceq.l  r1
  FFF1FB72  02                rts

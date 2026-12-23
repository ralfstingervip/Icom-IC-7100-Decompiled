; ============================================================================
; Function: sub_FFF4E48E
; Address:  0xFFF4E48E - 0xFFF4E4AB (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0A382 (sub_FFF0A281) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF4E05E (sub_FFF4E05E) [Code_Near_Call]
;   -> 0xFFF3EEFF (sub_FFF3EEFF) [Code_Near_Jump]
; ============================================================================

sub_FFF4E48E:
  ; XREF IN: 0xFFF0A382(Code_Near_Call)
  FFF4E48E  7EA6              push.l  r6
  FFF4E490  EF16              mov.l   r1, r6
  FFF4E492  05A204FF          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF4E496  057C05FF          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF4E49A  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF4E4A0  EF62              mov.l   r6, r2
  FFF4E4A2  39BCFB            bsr.w   sub_FFF4E05E  ; XREF OUT: 0xFFF4E05E:sub_FFF4E05E
  FFF4E4A5  7EB6              pop     r6
  FFF4E4A7  04580AFF          bra.a   sub_FFF3EEFF  ; XREF OUT: 0xFFF3EEFF:sub_FFF3EEFF

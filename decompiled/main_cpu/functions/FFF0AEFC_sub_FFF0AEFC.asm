; ============================================================================
; Function: sub_FFF0AEFC
; Address:  0xFFF0AEFC - 0xFFF0AF23 (size=39 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0730B (sub_FFF0730B) [Code_Near_Call]
;   -> 0xFFF0ABDF (sub_FFF0ABDF) [Code_Near_Jump]
; ============================================================================

sub_FFF0AEFC:
  ; XREF IN: 0xFFF7D818(Data_Offset)
  FFF0AEFC  7EA6              push.l  r6
  FFF0AEFE  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0AF04  B8C5              movu.w  4[r4], r5
  FFF0AF06  EF16              mov.l   r1, r6
  FFF0AF08  7251D4FE          add     #-12Ch, r5, r1
  FFF0AF0C  FD749105          divu    #5, r1
  FFF0AF10  754378            mov.l   #78h, r3 ; 'x'
  FFF0AF13  6602              mov.l   #0, r2
  FFF0AF15  5B11              movu.b  r1, r1
  FFF0AF17  39F4C3            bsr.w   sub_FFF0730B  ; XREF OUT: 0xFFF0730B:sub_FFF0730B
  FFF0AF1A  EF12              mov.l   r1, r2
  FFF0AF1C  EF61              mov.l   r6, r1
  FFF0AF1E  7EB6              pop     r6
  FFF0AF20  38BFFC            bra.w   sub_FFF0ABDF  ; XREF OUT: 0xFFF0ABDF:sub_FFF0ABDF

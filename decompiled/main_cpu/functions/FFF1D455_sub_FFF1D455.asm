; ============================================================================
; Function: sub_FFF1D455
; Address:  0xFFF1D455 - 0xFFF1D47D (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B637 (sub_FFF1B612) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF1D455:
  ; XREF IN: 0xFFF1B637(Code_Near_Call)
  FFF1D455  6605              mov.l   #0, r5
  FFF1D457  7351C0FB01        add     #1FBC0h, r5, r1
  FFF1D45C  6604              mov.l   #0, r4
  FFF1D45E  FB2210D60000      mov.l   #byte_D610, r2  ; XREF OUT: 0x0000D610:byte_D610
  FFF1D464  4341              sub     r4, r1
  FFF1D466  6613              mov.l   #1, r3
  FFF1D468  0546A1FF          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF1D46C  FB4210D60000      mov.l   #byte_D610, r4  ; XREF OUT: 0x0000D610:byte_D610
  FFF1D472  5845              movu.b  [r4], r5
  FFF1D474  FB4211D60000      mov.l   #byte_D611, r4  ; XREF OUT: 0x0000D611:byte_D611
  FFF1D47A  C345              mov.b   r5, [r4]
  FFF1D47C  02                rts

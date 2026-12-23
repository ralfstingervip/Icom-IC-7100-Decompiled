; ============================================================================
; Function: sub_FFF44B1E
; Address:  0xFFF44B1E - 0xFFF44BE2 (size=196 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1B9C4 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF44D3F (sub_FFF44BE2) [Code_Near_Call]
; ============================================================================

sub_FFF44B1E:
  ; XREF IN: 0xFFF1B9C4(Code_Near_Call), 0xFFF44D3F(Code_Near_Call)
  FFF44B1E  FB12CDDB0000      mov.l   #byte_DBCD, r1  ; XREF OUT: 0x0000DBCD:byte_DBCD
  FFF44B24  6623              mov.l   #2, r3
  FFF44B26  6602              mov.l   #0, r2
  FFF44B28  7F88              sstr.b
  FFF44B2A  FB12D2DB0000      mov.l   #byte_DBD2, r1  ; XREF OUT: 0x0000DBD2:byte_DBD2
  FFF44B30  6623              mov.l   #2, r3
  FFF44B32  6602              mov.l   #0, r2
  FFF44B34  7F88              sstr.b
  FFF44B36  FB52E0DB0000      mov.l   #byte_DBE0, r5  ; XREF OUT: 0x0000DBE0:byte_DBE0
  FFF44B3C  6602              mov.l   #0, r2
  FFF44B3E  FB42E2DB0000      mov.l   #byte_DBE2, r4  ; XREF OUT: 0x0000DBE2:byte_DBE2
  FFF44B44  F85500            mov.w   #0, [r5]
  FFF44B47  D342              mov.w   r2, [r4]
  FFF44B49  80C2              mov.b   r2, 2[r4]
  FFF44B4B  FB12E5DB0000      mov.l   #byte_DBE5, r1  ; XREF OUT: 0x0000DBE5:byte_DBE5
  FFF44B51  6683              mov.l   #8, r3
  FFF44B53  7F88              sstr.b
  FFF44B55  FB12EDDB0000      mov.l   #byte_DBED, r1  ; XREF OUT: 0x0000DBED:byte_DBED
  FFF44B5B  6683              mov.l   #8, r3
  FFF44B5D  6602              mov.l   #0, r2
  FFF44B5F  7F88              sstr.b
  FFF44B61  FB12F5DB0000      mov.l   #byte_DBF5, r1  ; XREF OUT: 0x0000DBF5:byte_DBF5
  FFF44B67  6683              mov.l   #8, r3
  FFF44B69  6602              mov.l   #0, r2
  FFF44B6B  7F88              sstr.b
  FFF44B6D  FB12FDDB0000      mov.l   #byte_DBFD, r1  ; XREF OUT: 0x0000DBFD:byte_DBFD
  FFF44B73  66C3              mov.l   #0Ch, r3
  FFF44B75  6602              mov.l   #0, r2
  FFF44B77  7F88              sstr.b
  FFF44B79  FB1209DC0000      mov.l   #byte_DC09, r1  ; XREF OUT: 0x0000DC09:byte_DC09
  FFF44B7F  6623              mov.l   #2, r3
  FFF44B81  6602              mov.l   #0, r2
  FFF44B83  7F88              sstr.b
  FFF44B85  FB42E2DB0000      mov.l   #byte_DBE2, r4  ; XREF OUT: 0x0000DBE2:byte_DBE2
  FFF44B8B  F9442900          mov.b   #0, 29h[r4]
  FFF44B8F  FB420CDC0000      mov.l   #byte_DC0C, r4  ; XREF OUT: 0x0000DC0C:byte_DC0C
  FFF44B95  F844FF            mov.b   #-1, [r4]
  FFF44B98  6602              mov.l   #0, r2
  FFF44B9A  FB420DDC0000      mov.l   #byte_DC0D, r4  ; XREF OUT: 0x0000DC0D:byte_DC0D
  FFF44BA0  C342              mov.b   r2, [r4]
  FFF44BA2  FB120EDC0000      mov.l   #byte_DC0E, r1  ; XREF OUT: 0x0000DC0E:byte_DC0E
  FFF44BA8  6653              mov.l   #5, r3
  FFF44BAA  7F88              sstr.b
  FFF44BAC  6602              mov.l   #0, r2
  FFF44BAE  FB42DA370000      mov.l   #byte_37DA, r4  ; XREF OUT: 0x000037DA:byte_37DA
  FFF44BB4  D342              mov.w   r2, [r4]
  FFF44BB6  FB1219DC0000      mov.l   #byte_DC19, r1  ; XREF OUT: 0x0000DC19:byte_DC19
  FFF44BBC  66C3              mov.l   #0Ch, r3
  FFF44BBE  7F88              sstr.b
  FFF44BC0  FB1225DC0000      mov.l   #byte_DC25, r1  ; XREF OUT: 0x0000DC25:byte_DC25
  FFF44BC6  6683              mov.l   #8, r3
  FFF44BC8  6602              mov.l   #0, r2
  FFF44BCA  7F88              sstr.b
  FFF44BCC  FB42D0DB0000      mov.l   #byte_DBD0, r4  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF44BD2  5845              movu.b  [r4], r5
  FFF44BD4  6435              and     #3, r5
  FFF44BD6  C345              mov.b   r5, [r4]
  FFF44BD8  FB42D1DB0000      mov.l   #byte_DBD1, r4  ; XREF OUT: 0x0000DBD1:byte_DBD1
  FFF44BDE  F84400            mov.b   #0, [r4]
  FFF44BE1  02                rts

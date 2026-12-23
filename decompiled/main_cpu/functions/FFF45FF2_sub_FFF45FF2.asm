; ============================================================================
; Function: sub_FFF45FF2
; Address:  0xFFF45FF2 - 0xFFF4604C (size=90 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF44E33 (sub_FFF44E23) [Code_Near_Jump]
;   <- 0xFFF44E67 (sub_FFF44E47) [Code_Near_Call]
; ============================================================================

sub_FFF45FF2:
  ; XREF IN: 0xFFF44E33(Code_Near_Jump), 0xFFF44E67(Code_Near_Call)
  FFF45FF2  6602              mov.l   #0, r2
  FFF45FF4  FB42E2DB0000      mov.l   #byte_DBE2, r4  ; XREF OUT: 0x0000DBE2:byte_DBE2
  FFF45FFA  D342              mov.w   r2, [r4]
  FFF45FFC  80C2              mov.b   r2, 2[r4]
  FFF45FFE  FB12E5DB0000      mov.l   #byte_DBE5, r1  ; XREF OUT: 0x0000DBE5:byte_DBE5
  FFF46004  6683              mov.l   #8, r3
  FFF46006  7F88              sstr.b
  FFF46008  FB12EDDB0000      mov.l   #byte_DBED, r1  ; XREF OUT: 0x0000DBED:byte_DBED
  FFF4600E  6683              mov.l   #8, r3
  FFF46010  6602              mov.l   #0, r2
  FFF46012  7F88              sstr.b
  FFF46014  FB12F5DB0000      mov.l   #byte_DBF5, r1  ; XREF OUT: 0x0000DBF5:byte_DBF5
  FFF4601A  6683              mov.l   #8, r3
  FFF4601C  6602              mov.l   #0, r2
  FFF4601E  7F88              sstr.b
  FFF46020  FB12FDDB0000      mov.l   #byte_DBFD, r1  ; XREF OUT: 0x0000DBFD:byte_DBFD
  FFF46026  66C3              mov.l   #0Ch, r3
  FFF46028  6602              mov.l   #0, r2
  FFF4602A  7F88              sstr.b
  FFF4602C  FB1209DC0000      mov.l   #byte_DC09, r1  ; XREF OUT: 0x0000DC09:byte_DC09
  FFF46032  6623              mov.l   #2, r3
  FFF46034  6602              mov.l   #0, r2
  FFF46036  7F88              sstr.b
  FFF46038  6605              mov.l   #0, r5
  FFF4603A  FB42E2DB0000      mov.l   #byte_DBE2, r4  ; XREF OUT: 0x0000DBE2:byte_DBE2
  FFF46040  C74529            mov.b   r5, 29h[r4]
  FFF46043  FB42D1DB0000      mov.l   #byte_DBD1, r4  ; XREF OUT: 0x0000DBD1:byte_DBD1
  FFF46049  C345              mov.b   r5, [r4]
  FFF4604B  02                rts

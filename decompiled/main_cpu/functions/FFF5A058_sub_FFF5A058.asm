; ============================================================================
; Function: sub_FFF5A058
; Address:  0xFFF5A058 - 0xFFF5A085 (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF59B99 (sub_FFF59AB8) [Code_Near_Call]
; ============================================================================

sub_FFF5A058:
  ; XREF IN: 0xFFF59B99(Code_Near_Call)
  FFF5A058  FB1264FB0000      mov.l   #byte_FB64, r1  ; XREF OUT: 0x0000FB64:byte_FB64
  FFF5A05E  754332            mov.l   #32h, r3 ; '2'
  FFF5A061  6602              mov.l   #0, r2
  FFF5A063  7F88              sstr.b
  FFF5A065  FB12CC680000      mov.l   #byte_68CC, r1  ; XREF OUT: 0x000068CC:byte_68CC
  FFF5A06B  754364            mov.l   #64h, r3 ; 'd'
  FFF5A06E  6602              mov.l   #0, r2
  FFF5A070  7F88              sstr.b
  FFF5A072  6605              mov.l   #0, r5
  FFF5A074  FB4230690000      mov.l   #byte_6930, r4  ; XREF OUT: 0x00006930:byte_6930
  FFF5A07A  D345              mov.w   r5, [r4]
  FFF5A07C  FB4296FB0000      mov.l   #byte_FB96, r4  ; XREF OUT: 0x0000FB96:byte_FB96
  FFF5A082  C345              mov.b   r5, [r4]
  FFF5A084  02                rts

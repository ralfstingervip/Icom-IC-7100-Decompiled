; ============================================================================
; Function: sub_FFF21764
; Address:  0xFFF21764 - 0xFFF21795 (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF21753 (sub_FFF21736) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF0E4E0 (sub_FFF0E4E0) [Code_Near_Call]
;   -> 0xFFF10C0D (sub_FFF10C0D) [Code_Near_Call]
;   -> 0xFFF0E55D (sub_FFF0E55D) [Code_Near_Call]
;   -> 0xFFF3EEC4 (sub_FFF3EEC4) [Code_Near_Jump]
; ============================================================================

sub_FFF21764:
  ; XREF IN: 0xFFF21753(Code_Near_Call)
  FFF21764  7EA6              push.l  r6
  FFF21766  FB52AED50000      mov.l   #byte_D5AE, r5  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF2176C  C351              mov.b   r1, [r5]
  FFF2176E  05A4D201          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF21772  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF21778  EF16              mov.l   r1, r6
  FFF2177A  0566CDFE          bsr.a   sub_FFF0E4E0  ; XREF OUT: 0xFFF0E4E0:sub_FFF0E4E0
  FFF2177E  058FF4FE          bsr.a   sub_FFF10C0D  ; XREF OUT: 0xFFF10C0D:sub_FFF10C0D
  FFF21782  6101              cmp     #0, r1
  FFF21784  FCDB28            scge.l  r2
  FFF21787  6603              mov.l   #0, r3
  FFF21789  EF61              mov.l   r6, r1
  FFF2178B  05D2CDFE          bsr.a   sub_FFF0E55D  ; XREF OUT: 0xFFF0E55D:sub_FFF0E55D
  FFF2178F  7EB6              pop     r6
  FFF21791  0433D701          bra.a   sub_FFF3EEC4  ; XREF OUT: 0xFFF3EEC4:sub_FFF3EEC4

; ============================================================================
; Function: sub_FFF4D23C
; Address:  0xFFF4D23C - 0xFFF4D26C (size=48 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF37B10 (sub_FFF37AFC) [Code_Near_Call]
;   <- 0xFFF3B76B (sub_FFF3B75A) [Code_Near_Call]
;   <- 0xFFF4D8B9 (sub_FFF4D8B5) [Code_Near_Call]
;   <- 0xFFF4D8DF (sub_FFF4D8DB) [Code_Near_Call]
;   <- 0xFFF51B6C (sub_FFF51B28) [Code_Near_Call]
;   <- 0xFFF5230B (sub_FFF522DE) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF57435 (sub_FFF57435) [Code_Near_Call]
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF57451 (sub_FFF57451) [Code_Near_Call]
;   -> 0xFFF5AE91 (sub_FFF5AE91) [Code_Near_Call]
; ============================================================================

sub_FFF4D23C:
  ; XREF IN: 0xFFF37B10(Code_Near_Call), 0xFFF3B76B(Code_Near_Call), 0xFFF4D8B9(Code_Near_Call), 0xFFF4D8DF(Code_Near_Call), 0xFFF51B6C(Code_Near_Call), 0xFFF5230B(Code_Near_Call)
  FFF4D23C  7EA6              push.l  r6
  FFF4D23E  5B11              movu.b  r1, r1
  FFF4D240  6111              cmp     #1, r1
  FFF4D242  17                beq.s   loc_FFF4D249  ; XREF OUT: 0xFFF4D249:loc_FFF4D249
  FFF4D243  6121              cmp     #2, r1
  FFF4D245  2010              beq.b   loc_FFF4D255  ; XREF OUT: 0xFFF4D255:loc_FFF4D255
  FFF4D247  2E1E              bra.b   loc_FFF4D265  ; XREF OUT: 0xFFF4D265:loc_FFF4D265
loc_FFF4D249:
  ; XREF IN: 0xFFF4D242(Code_Near_Jump)
  FFF4D249  05ECA100          bsr.a   sub_FFF57435  ; XREF OUT: 0xFFF57435:sub_FFF57435
  FFF4D24D  EF16              mov.l   r1, r6
  FFF4D24F  0504BA00          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF4D253  2E0E              bra.b   loc_FFF4D261  ; XREF OUT: 0xFFF4D261:loc_FFF4D261
loc_FFF4D255:
  ; XREF IN: 0xFFF4D245(Code_Near_Jump)
  FFF4D255  05FCA100          bsr.a   sub_FFF57451  ; XREF OUT: 0xFFF57451:sub_FFF57451
  FFF4D259  EF16              mov.l   r1, r6
  FFF4D25B  6601              mov.l   #0, r1
  FFF4D25D  0534DC00          bsr.a   sub_FFF5AE91  ; XREF OUT: 0xFFF5AE91:sub_FFF5AE91
loc_FFF4D261:
  ; XREF IN: 0xFFF4D253(Code_Near_Jump)
  FFF4D261  4716              cmp     r1, r6
  FFF4D263  2904              blt.b   loc_FFF4D267  ; XREF OUT: 0xFFF4D267:loc_FFF4D267
loc_FFF4D265:
  ; XREF IN: 0xFFF4D247(Code_Near_Jump)
  FFF4D265  6606              mov.l   #0, r6
loc_FFF4D267:
  ; XREF IN: 0xFFF4D263(Code_Near_Jump)
  FFF4D267  EF61              mov.l   r6, r1
  FFF4D269  3F6601            rtsd    #4, r6-r6

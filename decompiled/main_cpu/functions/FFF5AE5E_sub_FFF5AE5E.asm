; ============================================================================
; Function: sub_FFF5AE5E
; Address:  0xFFF5AE5E - 0xFFF5AE91 (size=51 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF120D5 (sub_FFF1208F) [Code_Near_Call]
;   <- 0xFFF1221D (sub_FFF121E0) [Code_Near_Call]
;   <- 0xFFF4D52C (sub_FFF4D50E) [Code_Near_Call]
;   <- 0xFFF4FACE (sub_FFF4FAB6) [Code_Near_Call]
;   <- 0xFFF574EE (sub_FFF57469) [Code_Near_Call]
;   <- 0xFFF581E8 (sub_FFF57EA9) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF5AE5E:
  ; XREF IN: 0xFFF120D5(Code_Near_Call), 0xFFF1221D(Code_Near_Call), 0xFFF4D52C(Code_Near_Call), 0xFFF4FACE(Code_Near_Call), 0xFFF574EE(Code_Near_Call), 0xFFF581E8(Code_Near_Call)
  FFF5AE5E  5B22              movu.b  r2, r2
  FFF5AE60  FB32ECEB0000      mov.l   #byte_EBEC, r3  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF5AE66  EF1F              mov.l   r1, r15
  FFF5AE68  6611              mov.l   #1, r1
  FFF5AE6A  4432              cmp     [r3], r2
  FFF5AE6C  2824              bge.b   loc_FFF5AE90  ; XREF OUT: 0xFFF5AE90:loc_FFF5AE90
  FFF5AE6E  FB5244CF0000      mov.l   #byte_CF44, r5  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF5AE74  FEC254            movu.b  [r2, r5], r4
  FFF5AE77  6603              mov.l   #0, r3
  FFF5AE79  6C44              shll    #4, r4
  FFF5AE7B  73354F8E01        add     #18E4Fh, r3, r5
  FFF5AE80  FF2154            add     r5, r4, r1
  FFF5AE83  4331              sub     r3, r1
  FFF5AE85  754310            mov.l   #10h, r3
  FFF5AE88  EFF2              mov.l   r15, r2
  FFF5AE8A  0524C7FB          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF5AE8E  6601              mov.l   #0, r1
loc_FFF5AE90:
  ; XREF IN: 0xFFF5AE6C(Code_Near_Jump)
  FFF5AE90  02                rts

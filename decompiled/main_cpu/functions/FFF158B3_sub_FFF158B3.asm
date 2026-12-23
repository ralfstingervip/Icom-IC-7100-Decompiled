; ============================================================================
; Function: sub_FFF158B3
; Address:  0xFFF158B3 - 0xFFF158E9 (size=54 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF23B85 (sub_FFF23B7A) [Code_Near_Call]
;   <- 0xFFF23BE2 (sub_FFF23BB1) [Code_Near_Call]
;   <- 0xFFF23FA3 (sub_FFF23F96) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF158B3:
  ; XREF IN: 0xFFF23B85(Code_Near_Call), 0xFFF23BE2(Code_Near_Call), 0xFFF23FA3(Code_Near_Call)
  FFF158B3  FB229A050000      mov.l   #byte_59A, r2  ; XREF OUT: 0x0000059A:byte_59A
  FFF158B9  FB1254050000      mov.l   #byte_554, r1  ; XREF OUT: 0x00000554:byte_554
  FFF158BF  754346            mov.l   #46h, r3 ; 'F'
  FFF158C2  05395D06          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF158C6  FB3250050000      mov.l   #byte_550, r3  ; XREF OUT: 0x00000550:byte_550
  FFF158CC  593497            movu.b  97h[r3], r4
  FFF158CF  6101              cmp     #0, r1
  FFF158D1  FCDB51            scne.l  r5
  FFF158D4  6164              cmp     #6, r4
  FFF158D6  2110              bne.b   loc_FFF158E6  ; XREF OUT: 0xFFF158E6:loc_FFF158E6
  FFF158D8  FB3240050000      mov.l   #byte_540, r3  ; XREF OUT: 0x00000540:byte_540
  FFF158DE  5834              movu.b  [r3], r4
  FFF158E0  75541B            cmp     #1Bh, r4
  FFF158E3  1B                bne.s   loc_FFF158E6  ; XREF OUT: 0xFFF158E6:loc_FFF158E6
  FFF158E4  6605              mov.l   #0, r5
loc_FFF158E6:
  ; XREF IN: 0xFFF158D6(Code_Near_Jump), 0xFFF158E3(Code_Near_Jump)
  FFF158E6  EF51              mov.l   r5, r1
  FFF158E8  02                rts

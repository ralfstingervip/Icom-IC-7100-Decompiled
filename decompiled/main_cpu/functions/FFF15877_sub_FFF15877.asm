; ============================================================================
; Function: sub_FFF15877
; Address:  0xFFF15877 - 0xFFF158B3 (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23ED9 (sub_FFF23E4F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF15877:
  ; XREF IN: 0xFFF23ED9(Code_Near_Call)
  FFF15877  7EA6              push.l  r6
  FFF15879  FB32E4050000      mov.l   #byte_5E4, r3  ; XREF OUT: 0x000005E4:byte_5E4
  FFF1587F  B03C              movu.b  1[r3], r4
  FFF15881  FB1254050000      mov.l   #byte_554, r1  ; XREF OUT: 0x00000554:byte_554
  FFF15887  4B41              add     r4, r1
  FFF15889  5815              movu.b  [r1], r5
  FFF1588B  6606              mov.l   #0, r6
  FFF1588D  755520            cmp     #20h, r5 ; ' '
  FFF15890  1D                bne.s   loc_FFF15895  ; XREF OUT: 0xFFF15895:loc_FFF15895
  FFF15891  6616              mov.l   #1, r6
  FFF15893  2E1B              bra.b   loc_FFF158AE  ; XREF OUT: 0xFFF158AE:loc_FFF158AE
loc_FFF15895:
  ; XREF IN: 0xFFF15890(Code_Near_Jump)
  FFF15895  5835              movu.b  [r3], r5
  FFF15897  4345              sub     r4, r5
  FFF15899  6125              cmp     #2, r5
  FFF1589B  2913              blt.b   loc_FFF158AE  ; XREF OUT: 0xFFF158AE:loc_FFF158AE
  FFF1589D  FB2232DEF9FF      mov.l   #unk_FFF9DE32, r2  ; XREF OUT: 0xFFF9DE32:unk_FFF9DE32
  FFF158A3  6623              mov.l   #2, r3
  FFF158A5  05565D06          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF158A9  6101              cmp     #0, r1
  FFF158AB  1B                bne.s   loc_FFF158AE  ; XREF OUT: 0xFFF158AE:loc_FFF158AE
  FFF158AC  6626              mov.l   #2, r6
loc_FFF158AE:
  ; XREF IN: 0xFFF15893(Code_Near_Jump), 0xFFF1589B(Code_Near_Jump), 0xFFF158AB(Code_Near_Jump)
  FFF158AE  EF61              mov.l   r6, r1
  FFF158B0  3F6601            rtsd    #4, r6-r6

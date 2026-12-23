; ============================================================================
; Function: sub_FFF2927C
; Address:  0xFFF2927C - 0xFFF292D1 (size=85 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B8C2 (sub_FFF1B771) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF292F5 (sub_FFF292F5) [Code_Near_Call]
;   -> 0xFFF29306 (sub_FFF29306) [Code_Near_Call]
;   -> 0xFFF29371 (sub_FFF29371) [Code_Near_Call]
;   -> 0xFFF29487 (sub_FFF29487) [Code_Near_Call]
;   -> 0xFFF29517 (sub_FFF29517) [Code_Near_Call]
;   -> 0xFFF29417 (sub_FFF29417) [Code_Near_Call]
; ============================================================================

sub_FFF2927C:
  ; XREF IN: 0xFFF1B8C2(Code_Near_Call)
  FFF2927C  7EA6              push.l  r6
  FFF2927E  6040              sub     #4, sp
  FFF29280  EF01              mov.l   sp, r1
  FFF29282  397300            bsr.w   sub_FFF292F5  ; XREF OUT: 0xFFF292F5:sub_FFF292F5
  FFF29285  398100            bsr.w   sub_FFF29306  ; XREF OUT: 0xFFF29306:sub_FFF29306
  FFF29288  39E900            bsr.w   sub_FFF29371  ; XREF OUT: 0xFFF29371:sub_FFF29371
  FFF2928B  5804              movu.b  4+var_4[sp], r4
  FFF2928D  6606              mov.l   #0, r6
  FFF2928F  6DA4              shll    #1Ah, r4
  FFF29291  69C4              shlr    #1Ch, r4
  FFF29293  5B42              movu.b  r4, r2
  FFF29295  FB421AAF0000      mov.l   #byte_AF1A, r4  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF2929B  5843              movu.b  [r4], r3
  FFF2929D  6DA3              shll    #1Ah, r3
  FFF2929F  69C3              shlr    #1Ch, r3
  FFF292A1  5B35              movu.b  r3, r5
  FFF292A3  4752              cmp     r5, r2
  FFF292A5  2111              bne.b   loc_FFF292B6  ; XREF OUT: 0xFFF292B6:loc_FFF292B6
  FFF292A7  F406              btst    #6, [sp].b
  FFF292A9  FCDB52            scgeu.l r5
  FFF292AC  EF53              mov.l   r5, r3
  FFF292AE  F446              btst    #6, [r4].b
  FFF292B0  FCDB52            scgeu.l r5
  FFF292B3  4753              cmp     r5, r3
  FFF292B5  13                beq.s   loc_FFF292B8  ; XREF OUT: 0xFFF292B8:loc_FFF292B8
loc_FFF292B6:
  ; XREF IN: 0xFFF292A5(Code_Near_Jump)
  FFF292B6  6616              mov.l   #1, r6
loc_FFF292B8:
  ; XREF IN: 0xFFF292B5(Code_Near_Jump)
  FFF292B8  EC01              mov.l   4+var_4[sp], r1
  FFF292BA  39CD01            bsr.w   sub_FFF29487  ; XREF OUT: 0xFFF29487:sub_FFF29487
  FFF292BD  EC01              mov.l   4+var_4[sp], r1
  FFF292BF  395802            bsr.w   sub_FFF29517  ; XREF OUT: 0xFFF29517:sub_FFF29517
  FFF292C2  EC01              mov.l   4+var_4[sp], r1
  FFF292C4  395301            bsr.w   sub_FFF29417  ; XREF OUT: 0xFFF29417:sub_FFF29417
  FFF292C7  6101              cmp     #0, r1
  FFF292C9  13                beq.s   loc_FFF292CC  ; XREF OUT: 0xFFF292CC:loc_FFF292CC
  FFF292CA  6616              mov.l   #1, r6
loc_FFF292CC:
  ; XREF IN: 0xFFF292C9(Code_Near_Jump)
  FFF292CC  EF61              mov.l   r6, r1
  FFF292CE  3F6602            rtsd    #8, r6-r6

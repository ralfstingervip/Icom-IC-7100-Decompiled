; ============================================================================
; Function: sub_FFF295CD
; Address:  0xFFF295CD - 0xFFF29624 (size=87 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0A166 (sub_FFF0A0F0) [Code_Near_Call]
;   <- 0xFFF2C4B6 (sub_FFF2C498) [Code_Near_Call]
;   <- 0xFFF2DA23 (sub_FFF2D9B5) [Code_Near_Call]
; ============================================================================

sub_FFF295CD:
  ; XREF IN: 0xFFF0A166(Code_Near_Call), 0xFFF2C4B6(Code_Near_Call), 0xFFF2DA23(Code_Near_Call)
  FFF295CD  7EA6              push.l  r6
  FFF295CF  5B3F              movu.b  r3, r15
  FFF295D1  71F5FF            add     #-1, r15, r5
  FFF295D4  FB32C0C10000      mov.l   #byte_C1C0, r3  ; XREF OUT: 0x0000C1C0:byte_C1C0
  FFF295DA  6C35              shll    #3, r5
  FFF295DC  EF26              mov.l   r2, r6
  FFF295DE  FF2453            add     r5, r3, r4
  FFF295E1  F81600            mov.l   #0, [r1]
  FFF295E4  F82600            mov.l   #0, [r2]
  FFF295E7  6602              mov.l   #0, r2
  FFF295E9  6244              add     #4, r4
  FFF295EB  2E0E              bra.b   loc_FFF295F9  ; XREF OUT: 0xFFF295F9:loc_FFF295F9
loc_FFF295ED:
  ; XREF IN: 0xFFF295FB(Code_Near_Jump)
  FFF295ED  EC45              mov.l   [r4], r5
  FFF295EF  6105              cmp     #0, r5
  FFF295F1  14                beq.s   loc_FFF295F5  ; XREF OUT: 0xFFF295F5:loc_FFF295F5
  FFF295F2  E315              mov.l   r5, [r1]
  FFF295F4  09                bra.s   loc_FFF295FD  ; XREF OUT: 0xFFF295FD:loc_FFF295FD
loc_FFF295F5:
  ; XREF IN: 0xFFF295F1(Code_Near_Jump)
  FFF295F5  6084              sub     #8, r4
  FFF295F7  6212              add     #1, r2
loc_FFF295F9:
  ; XREF IN: 0xFFF295EB(Code_Near_Jump)
  FFF295F9  47F2              cmp     r15, r2
  FFF295FB  29F2              blt.b   loc_FFF295ED  ; XREF OUT: 0xFFF295ED:loc_FFF295ED
loc_FFF295FD:
  ; XREF IN: 0xFFF295F4(Code_Near_Jump)
  FFF295FD  71F501            add     #1, r15, r5
  FFF29600  75421D            mov.l   #1Dh, r2
  FFF29603  6C35              shll    #3, r5
  FFF29605  43F2              sub     r15, r2
  FFF29607  4B53              add     r5, r3
  FFF29609  5B22              movu.b  r2, r2
  FFF2960B  6604              mov.l   #0, r4
  FFF2960D  2E10              bra.b   loc_FFF2961D  ; XREF OUT: 0xFFF2961D:loc_FFF2961D
loc_FFF2960F:
  ; XREF IN: 0xFFF2961F(Code_Near_Jump)
  FFF2960F  EC35              mov.l   [r3], r5
  FFF29611  6105              cmp     #0, r5
  FFF29613  16                beq.s   loc_FFF29619  ; XREF OUT: 0xFFF29619:loc_FFF29619
  FFF29614  E365              mov.l   r5, [r6]
  FFF29616  3F6601            rtsd    #4, r6-r6
loc_FFF29619:
  ; XREF IN: 0xFFF29613(Code_Near_Jump)
  FFF29619  6283              add     #8, r3
  FFF2961B  6214              add     #1, r4
loc_FFF2961D:
  ; XREF IN: 0xFFF2960D(Code_Near_Jump)
  FFF2961D  4724              cmp     r2, r4
  FFF2961F  29F0              blt.b   loc_FFF2960F  ; XREF OUT: 0xFFF2960F:loc_FFF2960F
  FFF29621  3F6601            rtsd    #4, r6-r6

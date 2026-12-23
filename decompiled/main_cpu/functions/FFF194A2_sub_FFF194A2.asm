; ============================================================================
; Function: sub_FFF194A2
; Address:  0xFFF194A2 - 0xFFF195F8 (size=342 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28DF3 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F70 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290D5 (sub_FFF28FBC) [Code_Near_Call]
; ============================================================================

sub_FFF194A2:
  ; XREF IN: 0xFFF28DF3(Code_Near_Call), 0xFFF28F70(Code_Near_Call), 0xFFF290D5(Code_Near_Call)
  FFF194A2  6E6A              pushm   r6-r10
  FFF194A4  FB8261DA0000      mov.l   #byte_DA61, r8  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF194AA  598303            movu.b  3[r8], r3
  FFF194AD  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF194B3  6606              mov.l   #0, r6
  FFF194B5  F454              btst    #4, [r5].b
  FFF194B7  FCDB42            scgeu.l r4
  FFF194BA  61A3              cmp     #0Ah, r3
  FFF194BC  220E              bgeu.b  loc_FFF194CA  ; XREF OUT: 0xFFF194CA:loc_FFF194CA
  FFF194BE  FBA233AA0000      mov.l   #byte_AA33, r10  ; XREF OUT: 0x0000AA33:byte_AA33
  FFF194C4  45A403            cmp     3[r10], r4
  FFF194C7  3A2E01            beq.w   loc_FFF195F5  ; XREF OUT: 0xFFF195F5:loc_FFF195F5
loc_FFF194CA:
  ; XREF IN: 0xFFF194BC(Code_Near_Jump)
  FFF194CA  FB32E8D50000      mov.l   #byte_D5E8, r3  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF194D0  5835              movu.b  [r3], r5
  FFF194D2  FBA233AA0000      mov.l   #byte_AA33, r10  ; XREF OUT: 0x0000AA33:byte_AA33
  FFF194D8  755517            cmp     #17h, r5
  FFF194DB  FCDB58            scge.l  r5
  FFF194DE  EF49              mov.l   r4, r9
  FFF194E0  C7A403            mov.b   r4, 3[r10]
  FFF194E3  FB4E408008        mov.l   #byte_88040, r4  ; XREF OUT: 0x00088040:byte_88040
  FFF194E8  F9840300          mov.b   #0, 3[r8]
  FFF194EC  B8C3              movu.w  4[r4], r3
  FFF194EE  EF54              mov.l   r5, r4
  FFF194F0  751418            mul     #18h, r4
  FFF194F3  FB72288BF8FF      mov.l   #unk_FFF88B28, r7  ; XREF OUT: 0xFFF88B28:unk_FFF88B28
  FFF194F9  EF4F              mov.l   r4, r15
  FFF194FB  4B74              add     r7, r4
  FFF194FD  6601              mov.l   #0, r1
loc_FFF194FF:
  ; XREF IN: 0xFFF1950C(Code_Near_Jump)
  FFF194FF  06C443            cmp     [r4].uw, r3
  FFF19502  290C              blt.b   loc_FFF1950E  ; XREF OUT: 0xFFF1950E:loc_FFF1950E
  FFF19504  6211              add     #1, r1
  FFF19506  5B11              movu.b  r1, r1
  FFF19508  6244              add     #4, r4
  FFF1950A  6151              cmp     #5, r1
  FFF1950C  29F3              blt.b   loc_FFF194FF  ; XREF OUT: 0xFFF194FF:loc_FFF194FF
loc_FFF1950E:
  ; XREF IN: 0xFFF19502(Code_Near_Jump)
  FFF1950E  44A1              cmp     [r10], r1
  FFF19510  2814              bge.b   loc_FFF19524  ; XREF OUT: 0xFFF19524:loc_FFF19524
  FFF19512  FDC215            shll    #2, r1, r5
  FFF19515  4B5F              add     r5, r15
  FFF19517  6227              add     #2, r7
  FFF19519  4BF7              add     r15, r7
  FFF1951B  06C473            cmp     [r7].uw, r3
  FFF1951E  2B06              ble.b   loc_FFF19524  ; XREF OUT: 0xFFF19524:loc_FFF19524
  FFF19520  6211              add     #1, r1
  FFF19522  5B11              movu.b  r1, r1
loc_FFF19524:
  ; XREF IN: 0xFFF19510(Code_Near_Jump), 0xFFF1951E(Code_Near_Jump)
  FFF19524  C3A1              mov.b   r1, [r10]
  FFF19526  6101              cmp     #0, r1
  FFF19528  2B04              ble.b   loc_FFF1952C  ; XREF OUT: 0xFFF1952C:loc_FFF1952C
  FFF1952A  EF16              mov.l   r1, r6
loc_FFF1952C:
  ; XREF IN: 0xFFF19528(Code_Near_Jump)
  FFF1952C  6109              cmp     #0, r9
  FFF1952E  2117              bne.b   loc_FFF19545  ; XREF OUT: 0xFFF19545:loc_FFF19545
  FFF19530  59A504            movu.b  4[r10], r5
  FFF19533  6105              cmp     #0, r5
  FFF19535  2023              beq.b   loc_FFF19558  ; XREF OUT: 0xFFF19558:loc_FFF19558
  FFF19537  598504            movu.b  4[r8], r5
  FFF1953A  755514            cmp     #14h, r5
  FFF1953D  2310              bltu.b  loc_FFF1954D  ; XREF OUT: 0xFFF1954D:loc_FFF1954D
  FFF1953F  F9A40400          mov.b   #0, 4[r10]
  FFF19543  2E15              bra.b   loc_FFF19558  ; XREF OUT: 0xFFF19558:loc_FFF19558
loc_FFF19545:
  ; XREF IN: 0xFFF1952E(Code_Near_Jump)
  FFF19545  F9A40401          mov.b   #1, 4[r10]
  FFF19549  F9840400          mov.b   #0, 4[r8]
loc_FFF1954D:
  ; XREF IN: 0xFFF1953D(Code_Near_Jump)
  FFF1954D  FB52B1AEF9FF      mov.l   #unk_FFF9AEB1, r5  ; XREF OUT: 0xFFF9AEB1:unk_FFF9AEB1
  FFF19553  5B66              movu.b  r6, r6
  FFF19555  FEC656            movu.b  [r6, r5], r6
loc_FFF19558:
  ; XREF IN: 0xFFF19535(Code_Near_Jump), 0xFFF19543(Code_Near_Jump)
  FFF19558  5B66              movu.b  r6, r6
  FFF1955A  FB22A5AEF9FF      mov.l   #unk_FFF9AEA5, r2  ; XREF OUT: 0xFFF9AEA5:unk_FFF9AEA5
  FFF19560  FDC164            shll    #1, r6, r4
  FFF19563  FEC425            movu.b  [r4, r2], r5
  FFF19566  6105              cmp     #0, r5
  FFF19568  2B2D              ble.b   loc_FFF19595  ; XREF OUT: 0xFFF19595:loc_FFF19595
  FFF1956A  59A301            movu.b  1[r10], r3
  FFF1956D  6103              cmp     #0, r3
  FFF1956F  17                beq.s   loc_FFF19576  ; XREF OUT: 0xFFF19576:loc_FFF19576
  FFF19570  6113              cmp     #1, r3
  FFF19572  2013              beq.b   loc_FFF19585  ; XREF OUT: 0xFFF19585:loc_FFF19585
  FFF19574  2E1D              bra.b   loc_FFF19591  ; XREF OUT: 0xFFF19591:loc_FFF19591
loc_FFF19576:
  ; XREF IN: 0xFFF1956F(Code_Near_Jump)
  FFF19576  6613              mov.l   #1, r3
  FFF19578  C7A301            mov.b   r3, 1[r10]
  FFF1957B  C52A0402          mov.b   4[r2], 2[r10]
  FFF1957F  F9840500          mov.b   #0, 5[r8]
  FFF19583  2E0E              bra.b   loc_FFF19591  ; XREF OUT: 0xFFF19591:loc_FFF19591
loc_FFF19585:
  ; XREF IN: 0xFFF19572(Code_Near_Jump)
  FFF19585  598405            movu.b  5[r8], r4
  FFF19588  61A4              cmp     #0Ah, r4
  FFF1958A  2307              bltu.b  loc_FFF19591  ; XREF OUT: 0xFFF19591:loc_FFF19591
  FFF1958C  F9A40104          mov.b   #4, 1[r10]
  FFF19590  0A                bra.s   loc_FFF1959A  ; XREF OUT: 0xFFF1959A:loc_FFF1959A
loc_FFF19591:
  ; XREF IN: 0xFFF19574(Code_Near_Jump), 0xFFF19583(Code_Near_Jump), 0xFFF1958A(Code_Near_Jump)
  FFF19591  6143              cmp     #4, r3
  FFF19593  17                beq.s   loc_FFF1959A  ; XREF OUT: 0xFFF1959A:loc_FFF1959A
  FFF19594  09                bra.s   loc_FFF1959D  ; XREF OUT: 0xFFF1959D:loc_FFF1959D
loc_FFF19595:
  ; XREF IN: 0xFFF19568(Code_Near_Jump)
  FFF19595  6605              mov.l   #0, r5
  FFF19597  C7A501            mov.b   r5, 1[r10]
loc_FFF1959A:
  ; XREF IN: 0xFFF19590(Code_Near_Jump), 0xFFF19593(Code_Near_Jump)
  FFF1959A  C7A502            mov.b   r5, 2[r10]
loc_FFF1959D:
  ; XREF IN: 0xFFF19594(Code_Near_Jump)
  FFF1959D  FB42AAD50000      mov.l   #byte_D5AA, r4  ; XREF OUT: 0x0000D5AA:byte_D5AA
  FFF195A3  F447              btst    #7, [r4].b
  FFF195A5  FCDB52            scgeu.l r5
  FFF195A8  EF52              mov.l   r5, r2
  FFF195AA  EF53              mov.l   r5, r3
  FFF195AC  6146              cmp     #4, r6
  FFF195AE  FCDB58            scge.l  r5
  FFF195B1  4753              cmp     r5, r3
  FFF195B3  2019              beq.b   loc_FFF195CC  ; XREF OUT: 0xFFF195CC:loc_FFF195CC
  FFF195B5  6102              cmp     #0, r2
  FFF195B7  FCDB30            sceq.l  r3
  FFF195BA  7C03              btst    #0, r3
  FFF195BC  FCFC42            bmgeu   #7, [r4].b
  FFF195BF  FB32ABD50000      mov.l   #byte_D5AB, r3  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF195C5  5835              movu.b  [r3], r5
  FFF195C7  753532            or      #32h, r5 ; '2'
  FFF195CA  C335              mov.b   r5, [r3]
loc_FFF195CC:
  ; XREF IN: 0xFFF195B3(Code_Near_Jump)
  FFF195CC  F445              btst    #5, [r4].b
  FFF195CE  FCDB52            scgeu.l r5
  FFF195D1  EF52              mov.l   r5, r2
  FFF195D3  EF53              mov.l   r5, r3
  FFF195D5  6156              cmp     #5, r6
  FFF195D7  FCDB58            scge.l  r5
  FFF195DA  4753              cmp     r5, r3
  FFF195DC  2019              beq.b   loc_FFF195F5  ; XREF OUT: 0xFFF195F5:loc_FFF195F5
  FFF195DE  6102              cmp     #0, r2
  FFF195E0  FCDB50            sceq.l  r5
  FFF195E3  7C05              btst    #0, r5
  FFF195E5  FCF442            bmgeu   #5, [r4].b
  FFF195E8  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF195EE  F057              bset    #7, [r5].b
  FFF195F0  F054              bset    #4, [r5].b
  FFF195F2  3F6A05            rtsd    #14h, r6-r10
loc_FFF195F5:
  ; XREF IN: 0xFFF194C7(Code_Near_Jump), 0xFFF195DC(Code_Near_Jump)
  FFF195F5  3F6A05            rtsd    #14h, r6-r10

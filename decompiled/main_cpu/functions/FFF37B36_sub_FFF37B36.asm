; ============================================================================
; Function: sub_FFF37B36
; Address:  0xFFF37B36 - 0xFFF37B45 (size=390 bytes, chunks=2)
; Callees (2):
;   -> 0xFFF513B9 (sub_FFF513B9) [Code_Near_Call]
;   -> 0xFFF58F90 (sub_FFF58F90) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF37B36..0xFFF37B45 ---
sub_FFF37B36:
  ; XREF IN: 0xFFF7FF98(Data_Offset)
  FFF37B36  FB4248B6F9FF      mov.l   #unk_FFF9B648, r4  ; XREF OUT: 0xFFF9B648:unk_FFF9B648
  FFF37B3C  5B15              movu.b  r1, r5
  FFF37B3E  FEC541            movu.b  [r5, r4], r1
  FFF37B41  04339401          bra.a   loc_FFF50F74  ; XREF OUT: 0xFFF50F74:loc_FFF50F74
; --- Chunk 0xFFF50F74..0xFFF510EB ---
loc_FFF50F74:
  ; XREF IN: 0xFFF37B41(Code_Near_Jump)
  FFF50F74  6E67              pushm   r6-r7
  FFF50F76  EF16              mov.l   r1, r6
  FFF50F78  394104            bsr.w   sub_FFF513B9  ; XREF OUT: 0xFFF513B9:sub_FFF513B9
  FFF50F7B  EF17              mov.l   r1, r7
  FFF50F7D  FB525AD3F8FF      mov.l   #unk_FFF8D35A, r5  ; XREF OUT: 0xFFF8D35A:unk_FFF8D35A
  FFF50F83  6C11              shll    #1, r1
  FFF50F85  5B64              movu.b  r6, r4
  FFF50F87  4B15              add     r1, r5
  FFF50F89  755445            cmp     #45h, r4 ; 'E'
  FFF50F8C  204A              beq.b   loc_FFF50FD6  ; XREF OUT: 0xFFF50FD6:loc_FFF50FD6
  FFF50F8E  755446            cmp     #46h, r4 ; 'F'
  FFF50F91  204D              beq.b   loc_FFF50FDE  ; XREF OUT: 0xFFF50FDE:loc_FFF50FDE
  FFF50F93  75542B            cmp     #2Bh, r4 ; '+'
  FFF50F96  205F              beq.b   loc_FFF50FF5  ; XREF OUT: 0xFFF50FF5:loc_FFF50FF5
  FFF50F98  755447            cmp     #47h, r4 ; 'G'
  FFF50F9B  207E              beq.b   loc_FFF51019  ; XREF OUT: 0xFFF51019:loc_FFF51019
  FFF50F9D  755448            cmp     #48h, r4 ; 'H'
  FFF50FA0  3A8100            beq.w   loc_FFF51021  ; XREF OUT: 0xFFF51021:loc_FFF51021
  FFF50FA3  755449            cmp     #49h, r4 ; 'I'
  FFF50FA6  3A8300            beq.w   loc_FFF51029  ; XREF OUT: 0xFFF51029:loc_FFF51029
  FFF50FA9  75544A            cmp     #4Ah, r4 ; 'J'
  FFF50FAC  3AA000            beq.w   loc_FFF5104C  ; XREF OUT: 0xFFF5104C:loc_FFF5104C
  FFF50FAF  75544B            cmp     #4Bh, r4 ; 'K'
  FFF50FB2  3AD100            beq.w   loc_FFF51083  ; XREF OUT: 0xFFF51083:loc_FFF51083
  FFF50FB5  75544C            cmp     #4Ch, r4 ; 'L'
  FFF50FB8  3AE700            beq.w   loc_FFF5109F  ; XREF OUT: 0xFFF5109F:loc_FFF5109F
  FFF50FBB  75544D            cmp     #4Dh, r4 ; 'M'
  FFF50FBE  3AF700            beq.w   loc_FFF510B5  ; XREF OUT: 0xFFF510B5:loc_FFF510B5
  FFF50FC1  75544E            cmp     #4Eh, r4 ; 'N'
  FFF50FC4  3AF900            beq.w   loc_FFF510BD  ; XREF OUT: 0xFFF510BD:loc_FFF510BD
  FFF50FC7  75544F            cmp     #4Fh, r4 ; 'O'
  FFF50FCA  3AFB00            beq.w   loc_FFF510C5  ; XREF OUT: 0xFFF510C5:loc_FFF510C5
  FFF50FCD  755450            cmp     #50h, r4 ; 'P'
  FFF50FD0  3A0B01            beq.w   loc_FFF510DB  ; XREF OUT: 0xFFF510DB:loc_FFF510DB
  FFF50FD3  381101            bra.w   loc_FFF510E4  ; XREF OUT: 0xFFF510E4:loc_FFF510E4
loc_FFF50FD6:
  ; XREF IN: 0xFFF50F8C(Code_Near_Jump)
  FFF50FD6  F457              btst    #7, [r5].b
  FFF50FD8  FCDB52            scgeu.l r5
  FFF50FDB  380601            bra.w   loc_FFF510E1  ; XREF OUT: 0xFFF510E1:loc_FFF510E1
loc_FFF50FDE:
  ; XREF IN: 0xFFF50F91(Code_Near_Jump)
  FFF50FDE  F456              btst    #6, [r5].b
  FFF50FE0  FCDB52            scgeu.l r5
  FFF50FE3  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50FE9  EF56              mov.l   r5, r6
  FFF50FEB  B8BD              movu.w  6[r3], r5
  FFF50FED  6105              cmp     #0, r5
  FFF50FEF  3AF500            beq.w   loc_FFF510E4  ; XREF OUT: 0xFFF510E4:loc_FFF510E4
  FFF50FF2  387E00            bra.w   loc_FFF51070  ; XREF OUT: 0xFFF51070:loc_FFF51070
loc_FFF50FF5:
  ; XREF IN: 0xFFF50F96(Code_Near_Jump)
  FFF50FF5  F454              btst    #4, [r5].b
  FFF50FF7  FCDB52            scgeu.l r5
  FFF50FFA  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51000  EF56              mov.l   r5, r6
  FFF51002  B8BD              movu.w  6[r3], r5
  FFF51004  6105              cmp     #0, r5
  FFF51006  3ADE00            beq.w   loc_FFF510E4  ; XREF OUT: 0xFFF510E4:loc_FFF510E4
  FFF51009  5935EC            movu.b  0ECh[r3], r5
  FFF5100C  6115              cmp     #1, r5
  FFF5100E  3AD800            beq.w   loc_FFF510E6  ; XREF OUT: 0xFFF510E6:loc_FFF510E6
  FFF51011  6125              cmp     #2, r5
  FFF51013  3BD100            bne.w   loc_FFF510E4  ; XREF OUT: 0xFFF510E4:loc_FFF510E4
  FFF51016  38D000            bra.w   loc_FFF510E6  ; XREF OUT: 0xFFF510E6:loc_FFF510E6
loc_FFF51019:
  ; XREF IN: 0xFFF50F9B(Code_Near_Jump)
  FFF51019  F455              btst    #5, [r5].b
  FFF5101B  FCDB52            scgeu.l r5
  FFF5101E  38C300            bra.w   loc_FFF510E1  ; XREF OUT: 0xFFF510E1:loc_FFF510E1
loc_FFF51021:
  ; XREF IN: 0xFFF50FA0(Code_Near_Jump)
  FFF51021  F453              btst    #3, [r5].b
  FFF51023  FCDB52            scgeu.l r5
  FFF51026  387F00            bra.w   loc_FFF510A5  ; XREF OUT: 0xFFF510A5:loc_FFF510A5
loc_FFF51029:
  ; XREF IN: 0xFFF50FA6(Code_Near_Jump)
  FFF51029  F452              btst    #2, [r5].b
  FFF5102B  FCDB52            scgeu.l r5
  FFF5102E  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51034  EF56              mov.l   r5, r6
  FFF51036  B8BD              movu.w  6[r3], r5
  FFF51038  6105              cmp     #0, r5
  FFF5103A  1E                bne.s   loc_FFF51040  ; XREF OUT: 0xFFF51040:loc_FFF51040
  FFF5103B  6127              cmp     #2, r7
  FFF5103D  3AA700            beq.w   loc_FFF510E4  ; XREF OUT: 0xFFF510E4:loc_FFF510E4
loc_FFF51040:
  ; XREF IN: 0xFFF5103A(Code_Near_Jump)
  FFF51040  5831              movu.b  [r3], r1
  FFF51042  054E7F00          bsr.a   sub_FFF58F90  ; XREF OUT: 0xFFF58F90:sub_FFF58F90
  FFF51046  6101              cmp     #0, r1
  FFF51048  2024              beq.b   loc_FFF5106C  ; XREF OUT: 0xFFF5106C:loc_FFF5106C
  FFF5104A  2E26              bra.b   loc_FFF51070  ; XREF OUT: 0xFFF51070:loc_FFF51070
loc_FFF5104C:
  ; XREF IN: 0xFFF50FAC(Code_Near_Jump)
  FFF5104C  F451              btst    #1, [r5].b
  FFF5104E  FCDB52            scgeu.l r5
  FFF51051  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51057  EF56              mov.l   r5, r6
  FFF51059  B8BD              movu.w  6[r3], r5
  FFF5105B  6105              cmp     #0, r5
  FFF5105D  1E                bne.s   loc_FFF51063  ; XREF OUT: 0xFFF51063:loc_FFF51063
  FFF5105E  6127              cmp     #2, r7
  FFF51060  3A8400            beq.w   loc_FFF510E4  ; XREF OUT: 0xFFF510E4:loc_FFF510E4
loc_FFF51063:
  ; XREF IN: 0xFFF5105D(Code_Near_Jump)
  FFF51063  5831              movu.b  [r3], r1
  FFF51065  052B7F00          bsr.a   sub_FFF58F90  ; XREF OUT: 0xFFF58F90:sub_FFF58F90
  FFF51069  6101              cmp     #0, r1
  FFF5106B  1D                bne.s   loc_FFF51070  ; XREF OUT: 0xFFF51070:loc_FFF51070
loc_FFF5106C:
  ; XREF IN: 0xFFF51048(Code_Near_Jump)
  FFF5106C  6117              cmp     #1, r7
  FFF5106E  2076              beq.b   loc_FFF510E4  ; XREF OUT: 0xFFF510E4:loc_FFF510E4
loc_FFF51070:
  ; XREF IN: 0xFFF50FF2(Code_Near_Jump), 0xFFF5104A(Code_Near_Jump), 0xFFF5106B(Code_Near_Jump)
  FFF51070  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51076  5935EC            movu.b  0ECh[r3], r5
  FFF51079  6105              cmp     #0, r5
  FFF5107B  206B              beq.b   loc_FFF510E6  ; XREF OUT: 0xFFF510E6:loc_FFF510E6
  FFF5107D  6115              cmp     #1, r5
  FFF5107F  2165              bne.b   loc_FFF510E4  ; XREF OUT: 0xFFF510E4:loc_FFF510E4
  FFF51081  2E65              bra.b   loc_FFF510E6  ; XREF OUT: 0xFFF510E6:loc_FFF510E6
loc_FFF51083:
  ; XREF IN: 0xFFF50FB2(Code_Near_Jump)
  FFF51083  F450              btst    #0, [r5].b
  FFF51085  FCDB52            scgeu.l r5
  FFF51088  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF5108E  EF56              mov.l   r5, r6
  FFF51090  B8BD              movu.w  6[r3], r5
  FFF51092  6105              cmp     #0, r5
  FFF51094  2050              beq.b   loc_FFF510E4  ; XREF OUT: 0xFFF510E4:loc_FFF510E4
  FFF51096  5935EC            movu.b  0ECh[r3], r5
  FFF51099  6105              cmp     #0, r5
  FFF5109B  2149              bne.b   loc_FFF510E4  ; XREF OUT: 0xFFF510E4:loc_FFF510E4
  FFF5109D  2E49              bra.b   loc_FFF510E6  ; XREF OUT: 0xFFF510E6:loc_FFF510E6
loc_FFF5109F:
  ; XREF IN: 0xFFF50FB8(Code_Near_Jump)
  FFF5109F  F55701            btst    #7, 1[r5].b
  FFF510A2  FCDB52            scgeu.l r5
loc_FFF510A5:
  ; XREF IN: 0xFFF51026(Code_Near_Jump)
  FFF510A5  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF510AB  EF56              mov.l   r5, r6
  FFF510AD  B8BD              movu.w  6[r3], r5
  FFF510AF  6105              cmp     #0, r5
  FFF510B1  2033              beq.b   loc_FFF510E4  ; XREF OUT: 0xFFF510E4:loc_FFF510E4
  FFF510B3  2E33              bra.b   loc_FFF510E6  ; XREF OUT: 0xFFF510E6:loc_FFF510E6
loc_FFF510B5:
  ; XREF IN: 0xFFF50FBE(Code_Near_Jump)
  FFF510B5  F55601            btst    #6, 1[r5].b
  FFF510B8  FCDB52            scgeu.l r5
  FFF510BB  2E26              bra.b   loc_FFF510E1  ; XREF OUT: 0xFFF510E1:loc_FFF510E1
loc_FFF510BD:
  ; XREF IN: 0xFFF50FC4(Code_Near_Jump)
  FFF510BD  F55501            btst    #5, 1[r5].b
  FFF510C0  FCDB52            scgeu.l r5
  FFF510C3  2E1E              bra.b   loc_FFF510E1  ; XREF OUT: 0xFFF510E1:loc_FFF510E1
loc_FFF510C5:
  ; XREF IN: 0xFFF50FCA(Code_Near_Jump)
  FFF510C5  F55401            btst    #4, 1[r5].b
  FFF510C8  FCDB52            scgeu.l r5
  FFF510CB  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF510D1  EF56              mov.l   r5, r6
  FFF510D3  B235              movu.b  8[r3], r5
  FFF510D5  6105              cmp     #0, r5
  FFF510D7  210D              bne.b   loc_FFF510E4  ; XREF OUT: 0xFFF510E4:loc_FFF510E4
  FFF510D9  2E0D              bra.b   loc_FFF510E6  ; XREF OUT: 0xFFF510E6:loc_FFF510E6
loc_FFF510DB:
  ; XREF IN: 0xFFF50FD0(Code_Near_Jump)
  FFF510DB  F55301            btst    #3, 1[r5].b
  FFF510DE  FCDB52            scgeu.l r5
loc_FFF510E1:
  ; XREF IN: 0xFFF50FDB(Code_Near_Jump), 0xFFF5101E(Code_Near_Jump), 0xFFF510BB(Code_Near_Jump), 0xFFF510C3(Code_Near_Jump)
  FFF510E1  EF56              mov.l   r5, r6
  FFF510E3  0B                bra.s   loc_FFF510E6  ; XREF OUT: 0xFFF510E6:loc_FFF510E6
loc_FFF510E4:
  ; XREF IN: 0xFFF50FD3(Code_Near_Jump), 0xFFF50FEF(Code_Near_Jump), 0xFFF51006(Code_Near_Jump), 0xFFF51013(Code_Near_Jump), 0xFFF5103D(Code_Near_Jump), 0xFFF51060(Code_Near_Jump), 0xFFF5106E(Code_Near_Jump), 0xFFF5107F(Code_Near_Jump), ... (+4)
  FFF510E4  6616              mov.l   #1, r6
loc_FFF510E6:
  ; XREF IN: 0xFFF5100E(Code_Near_Jump), 0xFFF51016(Code_Near_Jump), 0xFFF5107B(Code_Near_Jump), 0xFFF51081(Code_Near_Jump), 0xFFF5109D(Code_Near_Jump), 0xFFF510B3(Code_Near_Jump), 0xFFF510D9(Code_Near_Jump), 0xFFF510E3(Code_Near_Jump)
  FFF510E6  5B61              movu.b  r6, r1
  FFF510E8  3F6702            rtsd    #8, r6-r7

; ============================================================================
; Function: sub_FFF042B4
; Address:  0xFFF042B4 - 0xFFF04359 (size=165 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3569F (sub_FFF3569F) [Code_Near_Call]
;   -> 0xFFF35692 (sub_FFF35692) [Code_Near_Call]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Call]
;   -> 0xFFF047D4 (sub_FFF047D4) [Code_Near_Call]
; ============================================================================

sub_FFF042B4:
  ; XREF IN: 0xFFF7CFF4(Data_Offset)
  FFF042B4  7EA6              push.l  r6
  FFF042B6  5B11              movu.b  r1, r1
  FFF042B8  6101              cmp     #0, r1
  FFF042BA  3A9900            beq.w   loc_FFF04353  ; XREF OUT: 0xFFF04353:loc_FFF04353
  FFF042BD  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF042C3  B245              movu.b  8[r4], r5
  FFF042C5  6626              mov.l   #2, r6
  FFF042C7  64F5              and     #0Fh, r5
  FFF042C9  6195              cmp     #9, r5
  FFF042CB  1E                bne.s   loc_FFF042D1  ; XREF OUT: 0xFFF042D1:loc_FFF042D1
  FFF042CC  05D31303          bsr.a   sub_FFF3569F  ; XREF OUT: 0xFFF3569F:sub_FFF3569F
  FFF042D0  0D                bra.s   loc_FFF042D5  ; XREF OUT: 0xFFF042D5:loc_FFF042D5
loc_FFF042D1:
  ; XREF IN: 0xFFF042CB(Code_Near_Jump)
  FFF042D1  05C11303          bsr.a   sub_FFF35692  ; XREF OUT: 0xFFF35692:sub_FFF35692
loc_FFF042D5:
  ; XREF IN: 0xFFF042D0(Code_Near_Jump)
  FFF042D5  FB52102C0000      mov.l   #byte_2C10, r5  ; XREF OUT: 0x00002C10:byte_2C10
  FFF042DB  B8D4              movu.w  4[r5], r4
  FFF042DD  755458            cmp     #58h, r4 ; 'X'
  FFF042E0  2912              blt.b   loc_FFF042F2  ; XREF OUT: 0xFFF042F2:loc_FFF042F2
  FFF042E2  755459            cmp     #59h, r4 ; 'Y'
  FFF042E5  2A0D              bgt.b   loc_FFF042F2  ; XREF OUT: 0xFFF042F2:loc_FFF042F2
  FFF042E7  7143A9            add     #-57h, r4, r3
  FFF042EA  FB4221D50000      mov.l   #byte_D521, r4  ; XREF OUT: 0x0000D521:byte_D521
  FFF042F0  2E3C              bra.b   loc_FFF0432C  ; XREF OUT: 0xFFF0432C:loc_FFF0432C
loc_FFF042F2:
  ; XREF IN: 0xFFF042E0(Code_Near_Jump), 0xFFF042E5(Code_Near_Jump)
  FFF042F2  755462            cmp     #62h, r4 ; 'b'
  FFF042F5  2912              blt.b   loc_FFF04307  ; XREF OUT: 0xFFF04307:loc_FFF04307
  FFF042F7  755463            cmp     #63h, r4 ; 'c'
  FFF042FA  2A0D              bgt.b   loc_FFF04307  ; XREF OUT: 0xFFF04307:loc_FFF04307
  FFF042FC  71439F            add     #-61h, r4, r3
  FFF042FF  FB5227D50000      mov.l   #byte_D527, r5  ; XREF OUT: 0x0000D527:byte_D527
  FFF04305  2E15              bra.b   loc_FFF0431A  ; XREF OUT: 0xFFF0431A:loc_FFF0431A
loc_FFF04307:
  ; XREF IN: 0xFFF042F5(Code_Near_Jump), 0xFFF042FA(Code_Near_Jump)
  FFF04307  755468            cmp     #68h, r4 ; 'h'
  FFF0430A  2919              blt.b   loc_FFF04323  ; XREF OUT: 0xFFF04323:loc_FFF04323
  FFF0430C  755469            cmp     #69h, r4 ; 'i'
  FFF0430F  2A14              bgt.b   loc_FFF04323  ; XREF OUT: 0xFFF04323:loc_FFF04323
  FFF04311  714399            add     #-67h, r4, r3
  FFF04314  FB522DD50000      mov.l   #byte_D52D, r5  ; XREF OUT: 0x0000D52D:byte_D52D
loc_FFF0431A:
  ; XREF IN: 0xFFF04305(Code_Near_Jump)
  FFF0431A  5B33              movu.b  r3, r3
  FFF0431C  FDC134            shll    #1, r3, r4
  FFF0431F  4B54              add     r5, r4
  FFF04321  2E12              bra.b   loc_FFF04333  ; XREF OUT: 0xFFF04333:loc_FFF04333
loc_FFF04323:
  ; XREF IN: 0xFFF0430A(Code_Near_Jump), 0xFFF0430F(Code_Near_Jump)
  FFF04323  714396            add     #-6Ah, r4, r3
  FFF04326  FB4233D50000      mov.l   #byte_D533, r4  ; XREF OUT: 0x0000D533:byte_D533
loc_FFF0432C:
  ; XREF IN: 0xFFF042F0(Code_Near_Jump)
  FFF0432C  5B33              movu.b  r3, r3
  FFF0432E  FDC135            shll    #1, r3, r5
  FFF04331  4B54              add     r5, r4
loc_FFF04333:
  ; XREF IN: 0xFFF04321(Code_Near_Jump)
  FFF04333  6103              cmp     #0, r3
  FFF04335  1E                bne.s   loc_FFF0433B  ; XREF OUT: 0xFFF0433B:loc_FFF0433B
  FFF04336  75519B            cmp     #-65h, r1
  FFF04339  290E              blt.b   loc_FFF04347  ; XREF OUT: 0xFFF04347:loc_FFF04347
loc_FFF0433B:
  ; XREF IN: 0xFFF04335(Code_Near_Jump)
  FFF0433B  6103              cmp     #0, r3
  FFF0433D  200E              beq.b   loc_FFF0434B  ; XREF OUT: 0xFFF0434B:loc_FFF0434B
  FFF0433F  7145FE            add     #-2, r4, r5
  FFF04342  06C451            cmp     [r5].uw, r1
  FFF04345  2B06              ble.b   loc_FFF0434B  ; XREF OUT: 0xFFF0434B:loc_FFF0434B
loc_FFF04347:
  ; XREF IN: 0xFFF04339(Code_Near_Jump)
  FFF04347  D341              mov.w   r1, [r4]
  FFF04349  6616              mov.l   #1, r6
loc_FFF0434B:
  ; XREF IN: 0xFFF0433D(Code_Near_Jump), 0xFFF04345(Code_Near_Jump)
  FFF0434B  EF61              mov.l   r6, r1
  FFF0434D  39AF04            bsr.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
  FFF04350  3F6601            rtsd    #4, r6-r6
loc_FFF04353:
  ; XREF IN: 0xFFF042BA(Code_Near_Jump)
  FFF04353  398104            bsr.w   sub_FFF047D4  ; XREF OUT: 0xFFF047D4:sub_FFF047D4
  FFF04356  3F6601            rtsd    #4, r6-r6

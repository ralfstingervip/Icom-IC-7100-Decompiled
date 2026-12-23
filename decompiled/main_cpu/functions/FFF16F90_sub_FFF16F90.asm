; ============================================================================
; Function: sub_FFF16F90
; Address:  0xFFF16F90 - 0xFFF1700E (size=126 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23C7D (sub_FFF23C03) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1700E (sub_FFF1700E) [Code_Near_Call]
;   -> 0xFFF16EA9 (sub_FFF16EA9) [Code_Near_Call]
; ============================================================================

sub_FFF16F90:
  ; XREF IN: 0xFFF23C7D(Code_Near_Call)
  FFF16F90  7EA6              push.l  r6
  FFF16F92  FB3250050000      mov.l   #byte_550, r3  ; XREF OUT: 0x00000550:byte_550
  FFF16F98  5A350101          movu.b  101h[r3], r5
  FFF16F9C  6626              mov.l   #2, r6
  FFF16F9E  6155              cmp     #5, r5
  FFF16FA0  2506              bleu.b  loc_FFF16FA6  ; XREF OUT: 0xFFF16FA6:loc_FFF16FA6
  FFF16FA2  6646              mov.l   #4, r6
  FFF16FA4  2E65              bra.b   loc_FFF17009  ; XREF OUT: 0xFFF17009:loc_FFF17009
loc_FFF16FA6:
  ; XREF IN: 0xFFF16FA0(Code_Near_Jump)
  FFF16FA6  396800            bsr.w   sub_FFF1700E  ; XREF OUT: 0xFFF1700E:sub_FFF1700E
  FFF16FA9  6101              cmp     #0, r1
  FFF16FAB  205E              beq.b   loc_FFF17009  ; XREF OUT: 0xFFF17009:loc_FFF17009
  FFF16FAD  FB3250050000      mov.l   #byte_550, r3  ; XREF OUT: 0x00000550:byte_550
  FFF16FB3  5935FE            movu.b  0FEh[r3], r5
  FFF16FB6  6105              cmp     #0, r5
  FFF16FB8  1D                bne.s   loc_FFF16FBD  ; XREF OUT: 0xFFF16FBD:loc_FFF16FBD
  FFF16FB9  F934FE01          mov.b   #1, 0FEh[r3]
loc_FFF16FBD:
  ; XREF IN: 0xFFF16FB8(Code_Near_Jump)
  FFF16FBD  5A350101          movu.b  101h[r3], r5
  FFF16FC1  6125              cmp     #2, r5
  FFF16FC3  240F              bgtu.b  loc_FFF16FD2  ; XREF OUT: 0xFFF16FD2:loc_FFF16FD2
  FFF16FC5  5935FD            movu.b  0FDh[r3], r5
  FFF16FC8  6125              cmp     #2, r5
  FFF16FCA  2038              beq.b   loc_FFF17002  ; XREF OUT: 0xFFF17002:loc_FFF17002
  FFF16FCC  F934FD02          mov.b   #2, 0FDh[r3]
  FFF16FD0  2E32              bra.b   loc_FFF17002  ; XREF OUT: 0xFFF17002:loc_FFF17002
loc_FFF16FD2:
  ; XREF IN: 0xFFF16FC3(Code_Near_Jump)
  FFF16FD2  6135              cmp     #3, r5
  FFF16FD4  210F              bne.b   loc_FFF16FE3  ; XREF OUT: 0xFFF16FE3:loc_FFF16FE3
  FFF16FD6  5935FD            movu.b  0FDh[r3], r5
  FFF16FD9  6135              cmp     #3, r5
  FFF16FDB  2027              beq.b   loc_FFF17002  ; XREF OUT: 0xFFF17002:loc_FFF17002
  FFF16FDD  F934FD03          mov.b   #3, 0FDh[r3]
  FFF16FE1  2E21              bra.b   loc_FFF17002  ; XREF OUT: 0xFFF17002:loc_FFF17002
loc_FFF16FE3:
  ; XREF IN: 0xFFF16FD4(Code_Near_Jump)
  FFF16FE3  6155              cmp     #5, r5
  FFF16FE5  210F              bne.b   loc_FFF16FF4  ; XREF OUT: 0xFFF16FF4:loc_FFF16FF4
  FFF16FE7  5935FD            movu.b  0FDh[r3], r5
  FFF16FEA  6115              cmp     #1, r5
  FFF16FEC  2016              beq.b   loc_FFF17002  ; XREF OUT: 0xFFF17002:loc_FFF17002
  FFF16FEE  F934FD01          mov.b   #1, 0FDh[r3]
  FFF16FF2  2E10              bra.b   loc_FFF17002  ; XREF OUT: 0xFFF17002:loc_FFF17002
loc_FFF16FF4:
  ; XREF IN: 0xFFF16FE5(Code_Near_Jump)
  FFF16FF4  6145              cmp     #4, r5
  FFF16FF6  2113              bne.b   loc_FFF17009  ; XREF OUT: 0xFFF17009:loc_FFF17009
  FFF16FF8  5935FD            movu.b  0FDh[r3], r5
  FFF16FFB  6105              cmp     #0, r5
  FFF16FFD  15                beq.s   loc_FFF17002  ; XREF OUT: 0xFFF17002:loc_FFF17002
  FFF16FFE  F934FD00          mov.b   #0, 0FDh[r3]
loc_FFF17002:
  ; XREF IN: 0xFFF16FCA(Code_Near_Jump), 0xFFF16FD0(Code_Near_Jump), 0xFFF16FDB(Code_Near_Jump), 0xFFF16FE1(Code_Near_Jump), 0xFFF16FEC(Code_Near_Jump), 0xFFF16FF2(Code_Near_Jump), 0xFFF16FFD(Code_Near_Jump)
  FFF17002  6611              mov.l   #1, r1
  FFF17004  39A5FE            bsr.w   sub_FFF16EA9  ; XREF OUT: 0xFFF16EA9:sub_FFF16EA9
  FFF17007  EF16              mov.l   r1, r6
loc_FFF17009:
  ; XREF IN: 0xFFF16FA4(Code_Near_Jump), 0xFFF16FAB(Code_Near_Jump), 0xFFF16FF6(Code_Near_Jump)
  FFF17009  EF61              mov.l   r6, r1
  FFF1700B  3F6601            rtsd    #4, r6-r6

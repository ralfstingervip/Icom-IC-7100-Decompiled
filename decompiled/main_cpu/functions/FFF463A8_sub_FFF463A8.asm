; ============================================================================
; Function: sub_FFF463A8
; Address:  0xFFF463A8 - 0xFFF46499 (size=241 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF461A1 (sub_FFF46159) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF45D84 (sub_FFF45D84) [Code_Near_Call]
;   -> 0xFFF450DB (sub_FFF450DB) [Code_Near_Call]
;   -> 0xFFF4509D (sub_FFF4509D) [Code_Near_Call]
;   -> 0xFFF450AE (sub_FFF450AE) [Code_Near_Call]
; ============================================================================

sub_FFF463A8:
  ; XREF IN: 0xFFF461A1(Code_Near_Call)
  FFF463A8  05DCF9FF          bsr.a   sub_FFF45D84  ; XREF OUT: 0xFFF45D84:sub_FFF45D84
  FFF463AC  6101              cmp     #0, r1
  FFF463AE  2041              beq.b   loc_FFF463EF  ; XREF OUT: 0xFFF463EF:loc_FFF463EF
  FFF463B0  FB5E07C008        mov.l   #byte_8C007, r5  ; XREF OUT: 0x0008C007:byte_8C007
  FFF463B5  F55540            btst    #5, 40h[r5].b
  FFF463B8  FCDB52            scgeu.l r5
  FFF463BB  2120              bne.b   loc_FFF463DB  ; XREF OUT: 0xFFF463DB:loc_FFF463DB
  FFF463BD  FB32B7DC0000      mov.l   #byte_DCB7, r3  ; XREF OUT: 0x0000DCB7:byte_DCB7
  FFF463C3  5835              movu.b  [r3], r5
  FFF463C5  6105              cmp     #0, r5
  FFF463C7  211D              bne.b   loc_FFF463E4  ; XREF OUT: 0xFFF463E4:loc_FFF463E4
  FFF463C9  FB4243DA0000      mov.l   #byte_DA43, r4  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF463CF  B1C5              movu.b  6[r4], r5
  FFF463D1  7555C8            cmp     #-38h, r5
  FFF463D4  291B              blt.b   loc_FFF463EF  ; XREF OUT: 0xFFF463EF:loc_FFF463EF
  FFF463D6  F83401            mov.b   #1, [r3]
  FFF463D9  2E16              bra.b   loc_FFF463EF  ; XREF OUT: 0xFFF463EF:loc_FFF463EF
loc_FFF463DB:
  ; XREF IN: 0xFFF463BB(Code_Near_Jump)
  FFF463DB  FB32B7DC0000      mov.l   #byte_DCB7, r3  ; XREF OUT: 0x0000DCB7:byte_DCB7
  FFF463E1  F83400            mov.b   #0, [r3]
loc_FFF463E4:
  ; XREF IN: 0xFFF463C7(Code_Near_Jump)
  FFF463E4  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF463EA  3C5600            mov.b   #0, 6[r5]
  FFF463ED  2E03              bra.b   loc_FFF463F0  ; XREF OUT: 0xFFF463F0:loc_FFF463F0
loc_FFF463EF:
  ; XREF IN: 0xFFF463AE(Code_Near_Jump), 0xFFF463D4(Code_Near_Jump), 0xFFF463D9(Code_Near_Jump)
  FFF463EF  02                rts
loc_FFF463F0:
  ; XREF IN: 0xFFF463ED(Code_Near_Jump)
  FFF463F0  6E68              pushm   r6-r8
  FFF463F2  05E9ECFF          bsr.a   sub_FFF450DB  ; XREF OUT: 0xFFF450DB:sub_FFF450DB
  FFF463F6  6101              cmp     #0, r1
  FFF463F8  3B9500            bne.w   loc_FFF4648D  ; XREF OUT: 0xFFF4648D:loc_FFF4648D
  FFF463FB  FB4202DA0000      mov.l   #byte_DA02, r4  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF46401  B1C5              movu.b  6[r4], r5
  FFF46403  6125              cmp     #2, r5
  FFF46405  2205              bgeu.b  loc_FFF4640A  ; XREF OUT: 0xFFF4640A:loc_FFF4640A
  FFF46407  388F00            bra.w   loc_FFF46496  ; XREF OUT: 0xFFF46496:loc_FFF46496
loc_FFF4640A:
  ; XREF IN: 0xFFF46405(Code_Near_Jump)
  FFF4640A  FB62B8DC0000      mov.l   #byte_DCB8, r6  ; XREF OUT: 0x0000DCB8:byte_DCB8
  FFF46410  F466              btst    #6, [r6].b
  FFF46412  FCDB52            scgeu.l r5
  FFF46415  715400            add     #0, r5, r4
  FFF46418  2047              beq.b   loc_FFF4645F  ; XREF OUT: 0xFFF4645F:loc_FFF4645F
  FFF4641A  FB82BBDC0000      mov.l   #byte_DCBB, r8  ; XREF OUT: 0x0000DCBB:byte_DCBB
  FFF46420  5885              movu.b  [r8], r5
  FFF46422  6415              and     #1, r5
  FFF46424  6105              cmp     #0, r5
  FFF46426  15                beq.s   loc_FFF4642B  ; XREF OUT: 0xFFF4642B:loc_FFF4642B
  FFF46427  F467              btst    #7, [r6].b
  FFF46429  2136              bne.b   loc_FFF4645F  ; XREF OUT: 0xFFF4645F:loc_FFF4645F
loc_FFF4642B:
  ; XREF IN: 0xFFF46426(Code_Near_Jump)
  FFF4642B  FB72E4DC0000      mov.l   #byte_DCE4, r7  ; XREF OUT: 0x0000DCE4:byte_DCE4
  FFF46431  5875              movu.b  [r7], r5
  FFF46433  715140            add     #40h, r5, r1 ; '@'
  FFF46436  5B11              movu.b  r1, r1
  FFF46438  0565ECFF          bsr.a   sub_FFF4509D  ; XREF OUT: 0xFFF4509D:sub_FFF4509D
  FFF4643C  5875              movu.b  [r7], r5
  FFF4643E  FB12BCDC0000      mov.l   #byte_DCBC, r1  ; XREF OUT: 0x0000DCBC:byte_DCBC
  FFF46444  6355              mul     #5, r5
  FFF46446  4B51              add     r5, r1
  FFF46448  0566ECFF          bsr.a   sub_FFF450AE  ; XREF OUT: 0xFFF450AE:sub_FFF450AE
  FFF4644C  5875              movu.b  [r7], r5
  FFF4644E  6215              add     #1, r5
  FFF46450  C375              mov.b   r5, [r7]
  FFF46452  5B55              movu.b  r5, r5
  FFF46454  6145              cmp     #4, r5
  FFF46456  2304              bltu.b  loc_FFF4645A  ; XREF OUT: 0xFFF4645A:loc_FFF4645A
  FFF46458  F06E              bclr    #6, [r6].b
loc_FFF4645A:
  ; XREF IN: 0xFFF46456(Code_Near_Jump)
  FFF4645A  F88401            mov.b   #1, [r8]
  FFF4645D  2E30              bra.b   loc_FFF4648D  ; XREF OUT: 0xFFF4648D:loc_FFF4648D
loc_FFF4645F:
  ; XREF IN: 0xFFF46418(Code_Near_Jump), 0xFFF46429(Code_Near_Jump)
  FFF4645F  F467              btst    #7, [r6].b
  FFF46461  2035              beq.b   loc_FFF46496  ; XREF OUT: 0xFFF46496:loc_FFF46496
  FFF46463  FB82BBDC0000      mov.l   #byte_DCBB, r8  ; XREF OUT: 0x0000DCBB:byte_DCBB
  FFF46469  5885              movu.b  [r8], r5
  FFF4646B  6415              and     #1, r5
  FFF4646D  1D                bne.s   loc_FFF46472  ; XREF OUT: 0xFFF46472:loc_FFF46472
  FFF4646E  6104              cmp     #0, r4
  FFF46470  2126              bne.b   loc_FFF46496  ; XREF OUT: 0xFFF46496:loc_FFF46496
loc_FFF46472:
  ; XREF IN: 0xFFF4646D(Code_Near_Jump)
  FFF46472  FB52FADC0000      mov.l   #byte_DCFA, r5  ; XREF OUT: 0x0000DCFA:byte_DCFA
  FFF46478  5851              movu.b  [r5], r1
  FFF4647A  0523ECFF          bsr.a   sub_FFF4509D  ; XREF OUT: 0xFFF4509D:sub_FFF4509D
  FFF4647E  FB12FBDC0000      mov.l   #byte_DCFB, r1  ; XREF OUT: 0x0000DCFB:byte_DCFB
  FFF46484  052AECFF          bsr.a   sub_FFF450AE  ; XREF OUT: 0xFFF450AE:sub_FFF450AE
  FFF46488  F06F              bclr    #7, [r6].b
  FFF4648A  F88400            mov.b   #0, [r8]
loc_FFF4648D:
  ; XREF IN: 0xFFF463F8(Code_Near_Jump), 0xFFF4645D(Code_Near_Jump)
  FFF4648D  FB5202DA0000      mov.l   #byte_DA02, r5  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF46493  3C5600            mov.b   #0, 6[r5]
loc_FFF46496:
  ; XREF IN: 0xFFF46407(Code_Near_Jump), 0xFFF46461(Code_Near_Jump), 0xFFF46470(Code_Near_Jump)
  FFF46496  3F6803            rtsd    #0Ch, r6-r8
